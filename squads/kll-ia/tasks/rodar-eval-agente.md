---
task: rodar-eval-agente
squad: kll-ia
owner_agent: ai-evaluator
sla_hours: 48
gate: human_approval_required
---

# Task: Rodar eval de agente

## Objetivo

Executar eval (baseline antes de go-live OU eval mensal em produção OU A/B entre prompts), entregando métricas + veredito.

## Trigger

- Sub-task de `arquitetar-agente-cliente` (baseline).
- Cron ClickUp: dia 5 de cada mês (eval mensal em produção).
- Trigger de A/B vindo do `@ai-prompt`.

## Steps

1. `@dir-ia` identifica o agente alvo + escopo do eval.
2. `@ai-evaluator` executa `*golden` ou usa golden dataset existente.
3. Executa `*rubrica` (ou usa rúbrica existente).
4. Executa `*baseline` ou `*ab` ou `*mensal` conforme o caso.
5. Executa `*regressao` se eval mensal.
6. Preenche `templates/eval-framework.md` com resultado.
7. `*handoff` para `@qa-ia`.

## Definition of Done

- [ ] Golden dataset com 30+ casos.
- [ ] Rúbrica binária + qualitativa.
- [ ] Métricas calculadas (% aderência, % alucinação, latência média, custo médio).
- [ ] Sample humano em 10–20% para qualitativo.
- [ ] Intervalo de confiança calculado quando amostra < 100.
- [ ] Veredito (libera/sandbox/rejeita).
- [ ] Versionado em git.
- [ ] Checklist `qa-ia` ✅.
