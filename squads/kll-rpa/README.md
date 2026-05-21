# ⚙️ Squad RPA — `kll-rpa`

**Camada:** L2 (Execução) · **Foco: produto vendável**
**Diretor (L1):** `@dir-rpa` (Engrenagem) · **QA (L3):** `@qa-rpa`
**Versão:** 1.0.0

Squad que constrói, integra e monitora automações para clientes da KLL. Stack primária: **n8n** (auto-hospedado na VPS Hostinger). Secundárias quando necessário: Make e Zapier.

## Quando usar

- Cliente precisa automatizar um processo (vindo do `@gest-process` com passos `🤖` marcados).
- Cliente precisa de integração entre sistemas (CRM × ERP × planilha × API externa).
- Cliente quer dashboard de monitoramento de automações ativas.

## Agentes do squad

| Handle | Codinome | Especialidade |
|---|---|---|
| `@rpa-developer` | Roda | Construção de fluxos n8n (e Make/Zapier quando necessário) |
| `@rpa-integrator` | Conector | Integrações: APIs, webhooks, OAuth |
| `@rpa-monitor` | Vigia | Observabilidade: Langfuse, Telegram, health checks |

## Stack padrão KLL

- **Primário:** n8n (VPS Hostinger, auto-hospedado).
- **Secundário:** Make (quando cliente já usa) ou Zapier (apenas para fluxos triviais low-code).
- **Estado / triggers:** ClickUp (única fonte de verdade).
- **Observabilidade:** Langfuse + Telegram alertas.

## Tasks

| Task | Owner | SLA |
|---|---|---|
| `criar-fluxo-n8n` | rpa-developer | 5 dias |
| `integrar-api-externa` | rpa-integrator | 5 dias |
| `montar-dashboard-monitoring` | rpa-monitor | 3 dias |

## Checklist

`checklists/qa-rpa.md`.

## Tools do squad

- `tools/n8n.yaml` — definição MCP do n8n usada **exclusivamente por este squad** (movida em 2026-05-16 na refatoração n8n→`@kll-master`). Antes ficava em `.aiox-core/infrastructure/tools/mcp/n8n.yaml` como tool da plataforma; agora é tool de produto do `kll-rpa`.
