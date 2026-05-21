"""Dispatcher — invoca cadeia 3-step do squad via subprocess `claude -p`.

Sequência por task:
1. @kll-master *route {task_id}                  — roteia da L0 pro dir do squad
2. @dir-{area} *receive-demand task_id={task_id} — classifica tipo de demanda
3. @squad-orchestrator *run-squad {task_id}      — executa as N waves do squad

Cada step roda em subprocess separado com timeout = SQUAD_TIMEOUT_SECONDS (30min).
Logs salvos em Cerebelo/04-Logs-Agentes/{YYYY-MM-DD}/{task_id}-{step}.log.

Falha em qualquer step retorna {"success": False, "error": ..., "log_path": ...}.
"""

from __future__ import annotations

import logging
import subprocess
from datetime import datetime
from pathlib import Path

from config import PROJECT_ROOT, LOG_DIR, SQUAD_TIMEOUT_SECONDS

logger = logging.getLogger(__name__)


def dispatch_task(task_id: str, squad: str) -> dict:
    """Executa os 3 steps sequenciais via `claude -p`.

    squad: ex "kll-marketing" → area = "marketing"
    Retorna dict com success: bool, error: str (se !success), log_path: str.
    """
    area = squad.replace("kll-", "")  # marketing, juridico, etc

    steps = [
        ("route", f"@kll-master *route {task_id}"),
        ("receive", f"@dir-{area} *receive-demand task_id={task_id}"),
        ("run", f"@squad-orchestrator *run-squad {task_id}"),
    ]

    today = datetime.now().strftime("%Y-%m-%d")
    log_dir = LOG_DIR / today
    log_dir.mkdir(parents=True, exist_ok=True)

    for step_name, command in steps:
        log_path = log_dir / f"{task_id}-{step_name}.log"
        cmd = ["claude", "-p", command]

        logger.info("[%s] step=%s cmd=%s", task_id, step_name, command)

        try:
            with open(log_path, "w", encoding="utf-8") as log:
                result = subprocess.run(
                    cmd,
                    stdout=log,
                    stderr=subprocess.STDOUT,
                    cwd=str(PROJECT_ROOT),
                    timeout=SQUAD_TIMEOUT_SECONDS,
                    encoding="utf-8",
                )

            if result.returncode != 0:
                return {
                    "success": False,
                    "error": f"Step {step_name} exit code {result.returncode}",
                    "log_path": str(log_path),
                    "failed_step": step_name,
                }
        except subprocess.TimeoutExpired:
            return {
                "success": False,
                "error": f"Step {step_name} timeout após {SQUAD_TIMEOUT_SECONDS}s",
                "log_path": str(log_path),
                "failed_step": step_name,
            }
        except FileNotFoundError:
            return {
                "success": False,
                "error": "Binary 'claude' não encontrado no PATH — instalar Claude CLI",
                "log_path": str(log_path),
                "failed_step": step_name,
            }
        except Exception as e:
            return {
                "success": False,
                "error": f"Step {step_name} exception: {type(e).__name__}: {e}",
                "log_path": str(log_path),
                "failed_step": step_name,
            }

    return {"success": True}
