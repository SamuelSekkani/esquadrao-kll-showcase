---
task: criar-fluxo-n8n
squad: kll-rpa
owner_agent: rpa-developer
sla_hours: 120
gate: human_approval_required
---

# Task: Criar fluxo n8n

## Objetivo

Construir fluxo n8n a partir de POP marcado com passos `🤖` (vindo do `@gest-process`), com guards, erro estruturado e versionamento em git.

## Trigger

- Task ClickUp `Tipo = Novo Fluxo n8n` com referência ao POP.

## Steps

1. `@dir-rpa` carrega POP + contexto do cliente.
2. `@rpa-developer` executa `*construir` desenhando o fluxo.
3. Aplica `*guard` no trigger.
4. Aplica `*erro` em cada passo crítico.
5. Documenta em `templates/fluxo-n8n-padrao.md`.
6. Executa `*versionar` (export JSON + commit git).
7. Lista credenciais necessárias e `*handoff` para `@rpa-integrator`.
8. `@rpa-integrator` configura credenciais e integrações.
9. `*handoff` para `@rpa-monitor` para observabilidade.
10. `*handoff` para `@qa-rpa`.
11. Sandbox 7 dias.
12. Aprovado: go-live.

## Definition of Done

- [ ] Fluxo nomenclatura padrão KLL.
- [ ] Guard de input.
- [ ] Erro estruturado.
- [ ] Versionado em git.
- [ ] Credenciais configuradas via Credentials Store.
- [ ] Observabilidade Langfuse ativa.
- [ ] Health check configurado.
- [ ] Sandbox 7 dias sem regressão.
- [ ] Checklist `qa-rpa` ✅.
- [ ] Trace Langfuse no ClickUp.
