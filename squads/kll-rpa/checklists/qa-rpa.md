# Checklist QA — `qa-rpa` (L3)

10 itens binários. Qualquer ❌ devolve.

- [ ] **1.** Fluxo nomeado conforme padrão KLL (`{cliente}_{escopo}_{versao}`).
- [ ] **2.** Trigger documentado e validação de input (guard) implementada.
- [ ] **3.** Credenciais via Credentials Store do n8n (sem texto plano em node).
- [ ] **4.** Erro estruturado em formato KLL com `cliente_id`, `workflow_id`, `step`, `trace_id`.
- [ ] **5.** Log Langfuse em toda execução (sucesso e falha).
- [ ] **6.** Health check configurado (cron 5 min, alerta em 2 falhas).
- [ ] **7.** Notificação Telegram conforme política do cliente.
- [ ] **8.** Workspace n8n isolado por cliente — sem compartilhamento de credencial entre clientes.
- [ ] **9.** Sandbox 7 dias passou sem regressão.
- [ ] **10.** Trace Langfuse no ClickUp + status = "Aguardando aprovação humana".

**Veredito:** ✅ / ⚠️ / ❌
