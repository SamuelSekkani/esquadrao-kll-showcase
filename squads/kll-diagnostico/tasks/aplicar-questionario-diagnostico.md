---
task: aplicar-questionario-diagnostico
squad: kll-diagnostico
owner_agent: diag-questionnaire
sla_hours: 48
gate: human_approval_required
---

# Task: Aplicar questionário diagnóstico

## Objetivo

Tabular as respostas do questionário diagnóstico KLL para um cliente novo (ou em reavaliação), entregando uma base limpa para análise pelo `@diag-marca360`.

## Trigger

- Task ClickUp `Tipo = Diagnóstico — Questionário` na folder do cliente.
- Ou primeiro passo do fluxo `entregar-diagnostico-completo`.

## Steps

1. `@dir-diagnostico` carrega pacote inicial via `@mem-context-loader`.
2. `@diag-questionnaire` decide modo: entrevista (60–90 min) ou self-service.
3. Aplica/coleta respostas via `*entrevista` (com cliente ao vivo) ou recebe formulário preenchido.
4. Executa `*tabular` preenchendo `templates/questionario-base.md`.
5. Executa `*lacunas` para listar gaps.
6. `*handoff` para `@diag-marca360`.
7. (Em fluxo completo) `@diag-marca360` continua com `gerar-relatorio-marca360`.
8. `@qa-diagnostico` valida ao final.

## Definition of Done

- [ ] Todos os blocos do questionário tabulados.
- [ ] Lacunas explicitamente listadas.
- [ ] Respostas literais quando relevante (sem reescrita).
- [ ] Sem cross-contamination.
- [ ] Trace Langfuse no ClickUp.
- [ ] Log no Obsidian.
- [ ] Status ClickUp = "Aguardando aprovação humana" (apenas se entrega final) ou "Pronto para próximo agente" (se etapa intermediária).
