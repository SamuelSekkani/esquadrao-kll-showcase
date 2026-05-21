"""Heartbeat — daily log + silence detection.

Atualiza tools/polling/heartbeat.json a cada loop com:
- last_loop_at (ISO timestamp UTC)
- tasks_processed_session (contador da sessão atual)
- silence_email_sent (flag idempotência)

Verifica silêncio >24h e dispara email de alerta (única vez até reset).
Reset: quando há nova atividade (processed_count > 0), silence_email_sent volta a False.
"""

from __future__ import annotations

import json
import logging
from datetime import datetime, timezone
from typing import Any

from config import HEARTBEAT_FILE, SILENCE_THRESHOLD_HOURS

logger = logging.getLogger(__name__)


def _load() -> dict[str, Any]:
    if not HEARTBEAT_FILE.exists():
        return {}
    try:
        return json.loads(HEARTBEAT_FILE.read_text(encoding="utf-8"))
    except (json.JSONDecodeError, OSError) as e:
        logger.warning("heartbeat.json inválido (%s) — recomeçando do zero", e)
        return {}


def _save(data: dict[str, Any]) -> None:
    HEARTBEAT_FILE.parent.mkdir(parents=True, exist_ok=True)
    HEARTBEAT_FILE.write_text(json.dumps(data, indent=2, ensure_ascii=False), encoding="utf-8")


def update_heartbeat(processed_count: int) -> None:
    """Atualiza heartbeat após cada loop. Se processou tasks, reseta flag de silence email."""
    data = _load()
    data["last_loop_at"] = datetime.now(timezone.utc).isoformat()
    data["tasks_processed_session"] = data.get("tasks_processed_session", 0) + processed_count

    # Se houve atividade, libera novo email de silêncio caso volte a ficar parado
    if processed_count > 0:
        data["silence_email_sent"] = False

    _save(data)


def check_silence_and_alert() -> None:
    """Verifica silêncio prolongado e dispara email único."""
    # Import local pra evitar ciclo (email_sender → heartbeat → email_sender)
    from email_sender import send_silence_alert

    data = _load()
    last = data.get("last_loop_at")
    if not last:
        return

    hours_silent = (datetime.now(timezone.utc) - datetime.fromisoformat(last)).total_seconds() / 3600

    if hours_silent >= SILENCE_THRESHOLD_HOURS:
        if not data.get("silence_email_sent", False):
            logger.warning("Silêncio detectado: %.1fh sem atividade — enviando email", hours_silent)
            ok = send_silence_alert(int(hours_silent))
            if ok:
                data["silence_email_sent"] = True
                _save(data)
