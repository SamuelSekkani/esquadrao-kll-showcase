"""run.py — daemon principal Esquadrão KLL Polling.

Loop infinito a cada POLLING_FREQUENCY_SECONDS:
1. Checa killswitch (tools/polling/paused com conteúdo)
2. Itera SQUAD_LISTS — skipa squads em maturity BLOCKED_*
3. Pega tasks "aguardando triagem" via REST
4. Whitelist creator 48h pós-start
5. Rate limit global (20/h) + per-cliente (5/h)
6. claim_task (mutex + TTL)
7. dispatch_task (3-step subprocess claude -p)
8. Email aguardando aprovação (sucesso) OU erro (falha)
9. Heartbeat + silence check

Roda como systemd service na VPS (ver docs/setup/configurar-polling-vps.md).
"""

from __future__ import annotations

import logging
import signal
import sys
import time
from datetime import datetime, timezone, timedelta
from typing import Any

from config import (
    SQUAD_LISTS,
    POLLING_FREQUENCY_SECONDS,
    PAUSED_FILE,
    RATE_LIMIT_GLOBAL_PER_HOUR,
    RATE_LIMIT_PER_CLIENT_PER_HOUR,
    WHITELIST_CREATOR_EMAILS,
    WHITELIST_ENFORCED_UNTIL_HOURS,
    LOG_DIR,
    STATUS_AGUARDANDO_TRIAGEM,
    assert_config_complete,
)
from state import claim_task, mark_done, mark_failed, was_email_sent, mark_email_sent
from clickup_client import ClickUpClient
from dispatcher import dispatch_task
from email_sender import send_aguardando_aprovacao, send_error_email
from heartbeat import update_heartbeat, check_silence_and_alert

# ============================================================================
# Logging
# ============================================================================

LOG_DIR.mkdir(parents=True, exist_ok=True)
_log_file = LOG_DIR / f"polling-{datetime.now().strftime('%Y-%m-%d')}.log"
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(name)s: %(message)s",
    handlers=[
        logging.FileHandler(_log_file, encoding="utf-8"),
        logging.StreamHandler(sys.stdout),
    ],
)
logger = logging.getLogger("polling.run")

# ============================================================================
# State global do daemon (in-memory)
# ============================================================================

SESSION_START = datetime.now(timezone.utc)
_rate_limit_global_counter: list[datetime] = []
_rate_limit_per_client_counter: dict[str, list[datetime]] = {}
_shutdown_requested = False


# ============================================================================
# Helpers
# ============================================================================

def is_paused() -> bool:
    """Killswitch: arquivo paused existe E tem conteúdo não-vazio."""
    if not PAUSED_FILE.exists():
        return False
    try:
        return PAUSED_FILE.read_text(encoding="utf-8").strip() != ""
    except OSError:
        return False


def is_within_whitelist_window() -> bool:
    return (datetime.now(timezone.utc) - SESSION_START) < timedelta(hours=WHITELIST_ENFORCED_UNTIL_HOURS)


def is_creator_whitelisted(task: dict) -> bool:
    """Nas primeiras 48h, só aceita tasks de creator na whitelist."""
    if not is_within_whitelist_window():
        return True
    creator_email = (task.get("creator") or {}).get("email", "")
    return creator_email in WHITELIST_CREATOR_EMAILS


def check_rate_limits(cliente: str) -> tuple[bool, str | None]:
    """Verifica + limpa janela 1h. Retorna (ok, motivo_se_bloqueado)."""
    global _rate_limit_global_counter, _rate_limit_per_client_counter
    now = datetime.now(timezone.utc)

    _rate_limit_global_counter = [
        t for t in _rate_limit_global_counter if (now - t).total_seconds() < 3600
    ]
    if len(_rate_limit_global_counter) >= RATE_LIMIT_GLOBAL_PER_HOUR:
        return False, f"global_rate_limit ({len(_rate_limit_global_counter)}/{RATE_LIMIT_GLOBAL_PER_HOUR}/h)"

    client_list = _rate_limit_per_client_counter.get(cliente, [])
    client_list = [t for t in client_list if (now - t).total_seconds() < 3600]
    _rate_limit_per_client_counter[cliente] = client_list
    if len(client_list) >= RATE_LIMIT_PER_CLIENT_PER_HOUR:
        return False, f"client_rate_limit cliente='{cliente}' ({len(client_list)}/{RATE_LIMIT_PER_CLIENT_PER_HOUR}/h)"

    return True, None


def increment_rate(cliente: str) -> None:
    now = datetime.now(timezone.utc)
    _rate_limit_global_counter.append(now)
    _rate_limit_per_client_counter.setdefault(cliente, []).append(now)


def _extract_cliente(task: dict, cu: ClickUpClient) -> str:
    """Tenta extrair Cliente do task; fallback '—'."""
    return cu.get_custom_field(task, "Cliente") or "—"


# ============================================================================
# Signal handlers (graceful shutdown)
# ============================================================================

def _handle_signal(signum, _frame) -> None:
    global _shutdown_requested
    sig_name = signal.Signals(signum).name
    logger.warning("Sinal %s recebido — shutdown gracioso ao fim do loop atual", sig_name)
    _shutdown_requested = True


# ============================================================================
# Main loop
# ============================================================================

def main() -> int:
    logger.info("=" * 70)
    logger.info("Esquadrão KLL Polling — start")
    logger.info("Lists ativas (não-BLOCKED): %d", sum(
        1 for s in SQUAD_LISTS.values() if not s["maturity"].startswith("BLOCKED")
    ))
    logger.info("Frequência: %ds | Whitelist 48h: %s", POLLING_FREQUENCY_SECONDS, WHITELIST_CREATOR_EMAILS)
    logger.info("=" * 70)

    missing = assert_config_complete()
    if missing:
        logger.error("Config incompleta — vars ausentes: %s", missing)
        return 2

    signal.signal(signal.SIGINT, _handle_signal)
    signal.signal(signal.SIGTERM, _handle_signal)

    cu = ClickUpClient()

    while not _shutdown_requested:
        if is_paused():
            logger.warning("KILLSWITCH ativo (tools/polling/paused com conteúdo) — sleeping")
            time.sleep(POLLING_FREQUENCY_SECONDS)
            continue

        processed_count = 0

        try:
            for list_id, squad_info in SQUAD_LISTS.items():
                squad = squad_info["squad"]
                maturity = squad_info["maturity"]

                # Skip BLOCKED squads
                if maturity.startswith("BLOCKED"):
                    continue

                tasks = cu.get_tasks_by_status(list_id, STATUS_AGUARDANDO_TRIAGEM)
                if tasks:
                    logger.info("[%s] %d task(s) em 'aguardando triagem'", squad, len(tasks))

                for task in tasks:
                    task_id = task["id"]
                    cliente = _extract_cliente(task, cu)

                    if not is_creator_whitelisted(task):
                        creator = (task.get("creator") or {}).get("email", "<sem-email>")
                        logger.info("[%s] skipped: creator '%s' não na whitelist 48h", task_id, creator)
                        continue

                    ok, reason = check_rate_limits(cliente)
                    if not ok:
                        logger.warning("[%s] skipped: %s", task_id, reason)
                        continue

                    if not claim_task(task_id, squad, cliente):
                        continue  # running, debounce, ou retry quota esgotada

                    increment_rate(cliente)
                    processed_count += 1
                    logger.info("[%s] dispatching → %s (cliente='%s', maturity=%s)",
                                task_id, squad, cliente, maturity)

                    result = dispatch_task(task_id, squad)

                    if result["success"]:
                        mark_done(task_id)
                        if not was_email_sent(task_id, "aguardando_aprovacao"):
                            try:
                                task_data = cu.get_task(task_id)
                                qa_verdict = cu.get_custom_field(task_data, "Notas de Revisão")
                                if send_aguardando_aprovacao(task_id, task_data, qa_verdict):
                                    mark_email_sent(task_id, "aguardando_aprovacao")
                            except Exception as e:
                                logger.error("[%s] erro enviando email aguardando_aprovacao: %s",
                                             task_id, e, exc_info=True)
                    else:
                        mark_failed(task_id, result["error"])
                        if not was_email_sent(task_id, "error"):
                            try:
                                if send_error_email(task_id, result["error"], squad):
                                    mark_email_sent(task_id, "error")
                            except Exception as e:
                                logger.error("[%s] erro enviando email de erro: %s",
                                             task_id, e, exc_info=True)

            update_heartbeat(processed_count)
            check_silence_and_alert()

        except Exception as e:
            logger.error("Loop error: %s", e, exc_info=True)

        logger.info("Loop done. Processed: %d. Sleeping %ds.",
                    processed_count, POLLING_FREQUENCY_SECONDS)

        # Sleep interruptível por signal
        for _ in range(POLLING_FREQUENCY_SECONDS):
            if _shutdown_requested:
                break
            time.sleep(1)

    logger.info("Shutdown gracioso completo.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
