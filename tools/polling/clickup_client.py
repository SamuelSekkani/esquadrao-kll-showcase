"""ClickUp REST API wrapper — NÃO usa MCP.

MCP do ClickUp é exclusivo dos agentes Claude (rodando in-process). O daemon
Python externo precisa de REST direto. Esta classe encapsula:
- Listagem de tasks por status (preserva acentuação fato-008)
- Get task detalhado
- Extração de custom field por nome
- Retry com backoff em 429 (rate limit ClickUp)
"""

from __future__ import annotations

import logging
import time
from typing import Any

import requests

from config import CLICKUP_API_BASE, CLICKUP_API_TOKEN

logger = logging.getLogger(__name__)


class ClickUpClient:
    def __init__(self) -> None:
        if not CLICKUP_API_TOKEN:
            raise RuntimeError("CLICKUP_API_TOKEN não definido — verifique .env / .env.local")
        self.headers = {
            "Authorization": CLICKUP_API_TOKEN,
            "Content-Type": "application/json",
        }

    def get_tasks_by_status(self, list_id: str, status: str = "aguardando triagem") -> list[dict]:
        """Retorna tasks com status preservando acentuação (fato-008).

        Backoff exponencial em 429: 30s, 60s, 90s (3 tentativas).
        """
        url = f"{CLICKUP_API_BASE}/list/{list_id}/task"
        params = {"statuses[]": status, "include_closed": "false", "subtasks": "false"}

        for attempt in range(3):
            try:
                r = requests.get(url, headers=self.headers, params=params, timeout=30)
                if r.status_code == 200:
                    return r.json().get("tasks", [])
                elif r.status_code == 429:
                    wait = 30 * (attempt + 1)
                    logger.warning("ClickUp 429 (rate limit) na list %s; backoff %ds", list_id, wait)
                    time.sleep(wait)
                else:
                    logger.error(
                        "ClickUp %s em GET list/%s/task — status %d: %s",
                        r.status_code, list_id, r.status_code, r.text[:300]
                    )
                    return []
            except requests.RequestException as e:
                logger.error("ClickUp request exception na list %s (attempt %d): %s", list_id, attempt + 1, e)
                time.sleep(10)
        return []

    def get_task(self, task_id: str) -> dict:
        """Retorna task detalhada com custom_fields."""
        url = f"{CLICKUP_API_BASE}/task/{task_id}"
        r = requests.get(url, headers=self.headers, timeout=30)
        r.raise_for_status()
        return r.json()

    def get_custom_field(self, task: dict, field_name: str) -> Any:
        """Extrai valor de custom field por nome (a partir de task já carregada)."""
        for field in task.get("custom_fields", []):
            if field.get("name") == field_name:
                return field.get("value")
        return None
