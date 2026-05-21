"""Esquadrão KLL — Polling configuration.

Lê .env (carregado pelo python-dotenv) e expõe constantes consumidas pelos
demais módulos. Centraliza:
- IDs reais ClickUp (workspace, folder, 8 lists) com maturity por squad
- Polling intervals + timeouts + TTLs
- Rate limits global + per-cliente
- SMTP / Email destinations
- Whitelist creator 48h
- Paths (state, killswitch, logs)
"""

from __future__ import annotations

import os
from pathlib import Path

from dotenv import load_dotenv

# Tenta carregar .env.local primeiro (VPS local), depois .env (dev local)
_HERE = Path(__file__).resolve().parent
_LOCAL_ENV = _HERE / ".env.local"
_REPO_ENV = _HERE.parent.parent / ".env"
if _LOCAL_ENV.exists():
    load_dotenv(_LOCAL_ENV)
elif _REPO_ENV.exists():
    load_dotenv(_REPO_ENV)

# ============================================================================
# ClickUp
# ============================================================================

CLICKUP_API_TOKEN = os.getenv("CLICKUP_API_TOKEN", "")
CLICKUP_API_BASE = "https://api.clickup.com/api/v2"
FOLDER_SQUADS_ID = "901318254254"
WORKSPACE_ID = "90132972793"

# Custom field IDs (validados fato-005, 2026-05-18 via MCP)
CF_CLIENTE_ID = "399bc3e7-2466-4183-8a65-0e60192ba07f"
CF_AGENTE_RESPONSAVEL_ID = "70585812-0b98-4f63-8157-43f6410d5a2e"
CF_OUTPUT_PATH_ID = "cc167197-5031-4807-9ad3-6f9860eb23f7"
CF_NOTAS_REVISAO_ID = "3158fc0b-6fc7-451b-83e6-5383e4946cf2"
CF_TIPO_DEMANDA_ID = "412f1a6e-8055-4d38-bce3-09d85ed1b59b"

# ============================================================================
# 8 Lists do Folder Squads com mapeamento squad + regulated + maturity
# ============================================================================
# - regulated=True: P5 do KLL — disclaimer obrigatório, gate humano forte
# - maturity values: VALIDADO_E2E (mkt), NAO_VALIDADO (demais), BLOCKED_* (gestao, rpa)
# - Squads em BLOCKED_* são pulados pelo daemon (audit-squads-2026-05-21.md)
SQUAD_LISTS: dict[str, dict] = {
    "901327244882": {"squad": "kll-marketing",   "regulated": False, "maturity": "VALIDADO_E2E"},
    "901327244883": {"squad": "kll-diagnostico", "regulated": False, "maturity": "NAO_VALIDADO"},
    "901327244884": {"squad": "kll-gestao",      "regulated": False, "maturity": "BLOCKED_LGPD"},
    "901327244885": {"squad": "kll-juridico",    "regulated": True,  "maturity": "NAO_VALIDADO"},
    "901327244886": {"squad": "kll-contabil",    "regulated": True,  "maturity": "NAO_VALIDADO"},
    "901327244888": {"squad": "kll-tributario",  "regulated": True,  "maturity": "NAO_VALIDADO"},
    "901327244889": {"squad": "kll-ia",          "regulated": False, "maturity": "NAO_VALIDADO"},
    "901327244890": {"squad": "kll-rpa",         "regulated": False, "maturity": "BLOCKED_N8N"},
}

# Status preservando acentuação portuguesa (fato-008 — validado empiricamente)
STATUS_AGUARDANDO_TRIAGEM = "aguardando triagem"
STATUS_EM_EXECUCAO = "em execução"
STATUS_EM_QA = "em qa"
STATUS_AGUARDANDO_APROVACAO = "aguardando aprovação"
STATUS_APROVADO = "aprovado"
STATUS_REPROVADO = "reprovado"
STATUS_ARQUIVADO = "arquivado"

# ============================================================================
# Polling timings
# ============================================================================

POLLING_FREQUENCY_SECONDS = int(os.getenv("POLLING_FREQUENCY_SECONDS", 300))
SQUAD_TIMEOUT_SECONDS = int(os.getenv("SQUAD_TIMEOUT_SECONDS", 1800))  # 30min/wave
TTL_RUNNING_SECONDS = 2 * SQUAD_TIMEOUT_SECONDS                       # 1h anti-deadlock
TTL_DONE_SECONDS = 3600                                                # 1h debounce
TTL_FAILED_RETRY_SECONDS = 1800                                        # 30min antes de retry após falha

# ============================================================================
# Rate limits
# ============================================================================

RATE_LIMIT_GLOBAL_PER_HOUR = 20
RATE_LIMIT_PER_CLIENT_PER_HOUR = 5  # princípio P9 (orçamento por cliente)

# ============================================================================
# Email (Fase 7)
# ============================================================================

SMTP_HOST = os.getenv("SMTP_HOST", "smtp.gmail.com")
SMTP_PORT = int(os.getenv("SMTP_PORT", 587))
SMTP_USER = os.getenv("SMTP_USER", "dev.grupokll@gmail.com")
SMTP_APP_PASSWORD = os.getenv("SMTP_APP_PASSWORD", "")
EMAIL_TO = os.getenv("EMAIL_TO", "dev.grupokll@gmail.com")
EMAIL_FROM = SMTP_USER

# ============================================================================
# Whitelist creator 48h após start
# ============================================================================

WHITELIST_CREATOR_EMAILS = ["dev.grupokll@gmail.com"]
WHITELIST_ENFORCED_UNTIL_HOURS = 48

# ============================================================================
# Paths
# ============================================================================

PROJECT_ROOT = Path(__file__).resolve().parent.parent.parent
STATE_FILE = PROJECT_ROOT / "tools" / "polling" / "state.json"
HEARTBEAT_FILE = PROJECT_ROOT / "tools" / "polling" / "heartbeat.json"
PAUSED_FILE = PROJECT_ROOT / "tools" / "polling" / "paused"
LOG_DIR = PROJECT_ROOT / "Cerebelo" / "04-Logs-Agentes"
TEMPLATE_DIR = PROJECT_ROOT / "tools" / "polling" / "templates"

# Silence detection
SILENCE_THRESHOLD_HOURS = 24


def assert_config_complete() -> list[str]:
    """Retorna lista de variáveis obrigatórias ausentes. Vazia = OK."""
    missing = []
    if not CLICKUP_API_TOKEN:
        missing.append("CLICKUP_API_TOKEN")
    if not SMTP_APP_PASSWORD:
        missing.append("SMTP_APP_PASSWORD")
    return missing
