"""Email sender — SMTP wrapper (Gmail App Password).

3 trigger paths:
- send_aguardando_aprovacao: peça pronta para revisão humana
  • Subject pattern: "[Esquadrão KLL] {cliente} — {squad} — revisar"
  • Tag de maturidade: VALIDADO_E2E / NAO_VALIDADO / BLOCKED_*
  • Warning extra para squads regulados (P5: OAB/CRC/Tributário)
- send_error_email: falha em dispatch
- send_silence_alert: heartbeat >24h sem processar nada

Princípio fato-015-candidato: email SEMPRE diz "REVISAR", nunca "APROVADO".
Squad é produtividade assistida, não publicação autônoma.
"""

from __future__ import annotations

import logging
import smtplib
import ssl
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText

from config import (
    SMTP_HOST,
    SMTP_PORT,
    SMTP_USER,
    SMTP_APP_PASSWORD,
    EMAIL_TO,
    EMAIL_FROM,
    SQUAD_LISTS,
    TEMPLATE_DIR,
)

logger = logging.getLogger(__name__)


def _load_template(name: str) -> str:
    return (TEMPLATE_DIR / name).read_text(encoding="utf-8")


def _send_email(subject: str, html_body: str, text_body: str) -> bool:
    """Envia email com 1 anexo plain + 1 anexo HTML. Retorna True se sucedeu."""
    if not SMTP_APP_PASSWORD:
        logger.error("SMTP_APP_PASSWORD vazio — pulando envio do email '%s'", subject)
        return False

    msg = MIMEMultipart("alternative")
    msg["Subject"] = subject
    msg["From"] = EMAIL_FROM
    msg["To"] = EMAIL_TO

    msg.attach(MIMEText(text_body, "plain", "utf-8"))
    msg.attach(MIMEText(html_body, "html", "utf-8"))

    context = ssl.create_default_context()
    try:
        with smtplib.SMTP(SMTP_HOST, SMTP_PORT, timeout=30) as server:
            server.starttls(context=context)
            server.login(SMTP_USER, SMTP_APP_PASSWORD)
            server.send_message(msg)
        logger.info("Email enviado: %s", subject)
        return True
    except Exception as e:
        logger.error("Falha envio email '%s': %s", subject, e, exc_info=True)
        return False


# ============================================================================
# Helpers de squad maturity (fato-015-candidato + audit-squads-2026-05-21)
# ============================================================================

def _maturity_warning_html(maturity: str) -> str:
    if maturity == "VALIDADO_E2E":
        return '<div class="card-ok">✅ Squad validado em E2E real (kll-marketing — task 86ahkb5jc ESG/M.Fer). Variance ~20-25% esperada (fato-015-candidato).</div>'
    if maturity == "NAO_VALIDADO":
        return '<div class="card-warn">⚠️ <b>Squad NÃO-VALIDADO em E2E.</b> Output pode estar genérico (dir/orchestrator/qa ainda em v1.0). Revisar com atenção redobrada.</div>'
    if maturity.startswith("BLOCKED"):
        return f'<div class="card-error">🔴 Squad <b>BLOQUEADO</b> ({maturity}). Output produzido pode ser inválido. Investigar antes de usar.</div>'
    return ""


def _regulated_warning_html(regulated: bool) -> str:
    if regulated:
        return (
            '<div class="card-error">⚠️ <b>Squad REGULADO</b> — gate humano obrigatório (P5). '
            'Revisar contra compliance específico (OAB Provimento 205/2021 para jurídico, '
            'CRC/Resolução CFC para contábil, normas fiscais para tributário) antes de publicar.</div>'
        )
    return ""


def _custom_field_value(task_data: dict, name: str) -> str:
    for cf in task_data.get("custom_fields", []):
        if cf.get("name") == name:
            return str(cf.get("value") or "—")
    return "—"


# ============================================================================
# Public API
# ============================================================================

def send_aguardando_aprovacao(task_id: str, task_data: dict, qa_verdict: str | None) -> bool:
    """Envia email pro humano revisar peça que chegou em 'aguardando aprovação'."""
    list_id = (task_data.get("list") or {}).get("id", "")
    squad_info = SQUAD_LISTS.get(list_id, {})
    squad = squad_info.get("squad", "unknown")
    maturity = squad_info.get("maturity", "DESCONHECIDO")
    regulated = squad_info.get("regulated", False)

    cliente = _custom_field_value(task_data, "Cliente")
    tipo = _custom_field_value(task_data, "Tipo de Demanda")
    output_path = _custom_field_value(task_data, "Output Path")

    template = _load_template("email-aguardando-aprovacao.html")
    html = (template
        .replace("{{task_name}}", str(task_data.get("name", "")))
        .replace("{{cliente}}", cliente)
        .replace("{{tipo}}", tipo)
        .replace("{{squad}}", squad)
        .replace("{{maturity}}", maturity)
        .replace("{{output_path}}", output_path)
        .replace("{{regulated_warning}}", _regulated_warning_html(regulated))
        .replace("{{maturity_warning}}", _maturity_warning_html(maturity))
        .replace("{{qa_verdict}}", (qa_verdict or "—"))
        .replace("{{task_url}}", f"https://app.clickup.com/t/{task_id}")
    )

    flags = []
    if regulated:
        flags.append("⚠️ SQUAD REGULADO — gate humano obrigatório")
    if maturity == "NAO_VALIDADO":
        flags.append("⚠️ SQUAD NÃO-VALIDADO E2E — atenção redobrada")
    flags_text = "\n".join(flags) if flags else ""

    text = f"""[Esquadrão KLL] Tarefa para REVISÃO (não 'aprovado' — fato-015-candidato)

Cliente: {cliente}
Squad: {squad} ({maturity})
Tipo: {tipo}
Output Path: {output_path}
QA Veredito: {qa_verdict or '—'}

{flags_text}

Abrir no ClickUp: https://app.clickup.com/t/{task_id}

Esta peça PRECISA da sua revisão humana antes de publicar.
Sistema Esquadrão KLL v1.0 — gerado automaticamente.
"""

    subject = f"[Esquadrão KLL] {cliente} — {squad} — revisar"
    return _send_email(subject, html, text)


def send_error_email(task_id: str, error_details: str, squad: str = "unknown") -> bool:
    """Envia email quando dispatcher retorna failure."""
    template = _load_template("email-erro.html")
    html = (template
        .replace("{{task_id}}", task_id)
        .replace("{{squad}}", squad)
        .replace("{{error}}", error_details)
        .replace("{{task_url}}", f"https://app.clickup.com/t/{task_id}")
    )
    text = f"""[Esquadrão KLL] ERRO no dispatcher

Task: {task_id}
Squad: {squad}
Erro: {error_details}

Abrir no ClickUp: https://app.clickup.com/t/{task_id}

Investigar logs em Cerebelo/04-Logs-Agentes/{{YYYY-MM-DD}}/{task_id}-*.log
Sistema Esquadrão KLL v1.0.
"""
    subject = f"[Esquadrão KLL] ERRO — {squad} — {task_id}"
    return _send_email(subject, html, text)


def send_silence_alert(hours_silent: int) -> bool:
    """Email se polling fica >24h sem processar nada."""
    template = _load_template("email-heartbeat-silencio.html")
    html = template.replace("{{hours}}", str(hours_silent))
    text = f"""[Esquadrão KLL] Polling em silêncio há {hours_silent}h

O daemon não processou nenhuma task desde {hours_silent}h atrás.

Verificar VPS:
- sudo systemctl status esquadrao-kll-polling
- sudo journalctl -u esquadrao-kll-polling --since '1 day ago'
- Killswitch ativo? cat /opt/esquadrao-kll/tools/polling/paused

Possíveis causas: killswitch ativo, daemon parado, ClickUp API issue,
nenhuma task realmente criada no período.
"""
    subject = f"[Esquadrão KLL] Polling em silêncio há {hours_silent}h"
    return _send_email(subject, html, text)
