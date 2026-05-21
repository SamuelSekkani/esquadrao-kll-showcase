"""State mutex + TTL via portalocker (Windows + Linux compatible).

JSON-based state com lock exclusivo:
- claim_task: reserva task para processamento; respeita TTL running (anti-deadlock)
  e TTL done (debounce). Retry máx 1× após falha (TTL_FAILED_RETRY_SECONDS).
- mark_done / mark_failed: transições terminais por loop.
- was_email_sent / mark_email_sent: idempotência de envio de email.

Single-writer assumption: o daemon roda em instância única (systemd). Portalocker
garante atomicidade per-operação, não read-modify-write atômico — aceitável
porque há apenas 1 escritor.
"""

from __future__ import annotations

import json
import logging
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import portalocker

from config import (
    STATE_FILE,
    TTL_RUNNING_SECONDS,
    TTL_DONE_SECONDS,
    TTL_FAILED_RETRY_SECONDS,
)

logger = logging.getLogger(__name__)


def _now_iso() -> str:
    return datetime.now(timezone.utc).isoformat()


def _parse_iso(s: str) -> datetime:
    return datetime.fromisoformat(s)


def _seconds_since(iso_str: str) -> float:
    return (datetime.now(timezone.utc) - _parse_iso(iso_str)).total_seconds()


def _ensure_state_file() -> None:
    if not STATE_FILE.exists():
        STATE_FILE.parent.mkdir(parents=True, exist_ok=True)
        STATE_FILE.write_text("{}", encoding="utf-8")


def load_state() -> dict[str, Any]:
    _ensure_state_file()
    with portalocker.Lock(STATE_FILE, "r", timeout=10) as f:
        raw = f.read()
        return json.loads(raw) if raw.strip() else {}


def save_state(state: dict[str, Any]) -> None:
    _ensure_state_file()
    with portalocker.Lock(STATE_FILE, "w", timeout=10) as f:
        json.dump(state, f, indent=2, ensure_ascii=False, sort_keys=True)


def claim_task(task_id: str, squad: str, cliente: str) -> bool:
    """Reivindica task pra processamento.

    Retorna True se claim sucedido, False se task já está running (dentro do TTL),
    done recente (dentro do debounce), ou failed que não esgotou retry quota.

    TTLs (anti-deadlock):
    - running > 2× SQUAD_TIMEOUT → considera stuck, libera pra re-claim
    - done < TTL_DONE_SECONDS → debounce, skip
    - failed retry_count >= 1 → skip permanente
    - failed retry_count = 0, < TTL_FAILED_RETRY → skip, aguarda janela
    """
    state = load_state()
    entry = state.get(task_id)

    if entry:
        status = entry.get("status")
        if status == "running":
            if _seconds_since(entry["started_at"]) < TTL_RUNNING_SECONDS:
                return False
            logger.warning(
                "task %s estava running há %ds — considerada stuck, liberando para re-claim",
                task_id, int(_seconds_since(entry["started_at"]))
            )
        elif status == "done":
            if _seconds_since(entry["done_at"]) < TTL_DONE_SECONDS:
                return False
        elif status == "failed":
            if entry.get("retry_count", 0) >= 1:
                return False
            if _seconds_since(entry["failed_at"]) < TTL_FAILED_RETRY_SECONDS:
                return False

    state[task_id] = {
        "status": "running",
        "started_at": _now_iso(),
        "squad": squad,
        "cliente": cliente,
        "retry_count": entry.get("retry_count", 0) if entry else 0,
        # preserva emails_sent ao re-claim (evita re-emailar idempotente)
        "emails_sent": entry.get("emails_sent", []) if entry else [],
    }
    save_state(state)
    return True


def mark_done(task_id: str) -> None:
    state = load_state()
    if task_id in state:
        state[task_id]["status"] = "done"
        state[task_id]["done_at"] = _now_iso()
        save_state(state)


def mark_failed(task_id: str, error: str) -> None:
    state = load_state()
    if task_id in state:
        state[task_id]["status"] = "failed"
        state[task_id]["failed_at"] = _now_iso()
        state[task_id]["error"] = error
        state[task_id]["retry_count"] = state[task_id].get("retry_count", 0) + 1
        save_state(state)


def was_email_sent(task_id: str, event: str) -> bool:
    state = load_state()
    entry = state.get(task_id, {})
    return event in entry.get("emails_sent", [])


def mark_email_sent(task_id: str, event: str) -> None:
    state = load_state()
    if task_id in state:
        emails = state[task_id].get("emails_sent", [])
        if event not in emails:
            emails.append(event)
            state[task_id]["emails_sent"] = emails
            save_state(state)
