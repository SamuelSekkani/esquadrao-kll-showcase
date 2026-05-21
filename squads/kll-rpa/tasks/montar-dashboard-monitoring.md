---
task: montar-dashboard-monitoring
squad: kll-rpa
owner_agent: rpa-monitor
sla_hours: 72
gate: human_approval_required
---

# Task: Montar dashboard de monitoramento

## Objetivo

Configurar observabilidade completa de um fluxo (ou conjunto de fluxos) do cliente: trace Langfuse + alertas Telegram + health check + dashboard agregado.

## Trigger

- Sub-task de `criar-fluxo-n8n` (fluxo novo).
- Task isolada para revisar observabilidade existente.

## Steps

1. `@dir-rpa` carrega lista de fluxos do cliente + política de alerta.
2. `@rpa-monitor` executa `*instrumentar` adicionando trace Langfuse + spans.
3. Executa `*alerta` configurando alertas Telegram em `templates/alerta-telegram.md`.
4. Executa `*healthcheck` criando workflow paralelo cron 5 min.
5. Executa `*dashboard` montando dashboard agregado por cliente.
6. Testa: simula falha → confere alerta + health check trigger + post-mortem.
7. `*handoff` para `@qa-rpa`.

## Definition of Done

- [ ] Trace Langfuse em todas as execuções de produção.
- [ ] Spans em pontos críticos (LLM, HTTP relevante, decisão).
- [ ] Alertas Telegram conforme política (falha sempre; sucesso conforme combinado).
- [ ] Health check cron 5 min com 2-strike rule.
- [ ] Dashboard agregado documentado.
- [ ] PII mascarada em mensagens de alerta.
- [ ] Política de post-mortem 48h sev1 documentada.
- [ ] Teste de falha simulada passou (alerta disparou, post-mortem aberto).
- [ ] Checklist `qa-rpa` ✅.
