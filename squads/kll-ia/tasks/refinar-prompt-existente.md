---
task: refinar-prompt-existente
squad: kll-ia
owner_agent: ai-prompt
sla_hours: 24
gate: human_approval_required
---

# Task: Refinar prompt existente

## Objetivo

Diagnosticar e refinar um prompt de agente que está performando abaixo da rúbrica, com A/B documentado.

## Trigger

- Trace Langfuse aponta queda de aderência > 15% vs. baseline.
- Cliente reporta output inadequado.

## Steps

1. `@dir-ia` carrega traces do agente + golden dataset atual.
2. `@ai-evaluator` produz relatório de regressão.
3. `@ai-prompt` analisa diagnóstico e executa `*refinar`.
4. Propõe variante (`*ab`).
5. `@ai-evaluator` roda eval A/B no golden dataset.
6. Vence variante com maior aderência (com significância).
7. `*versionar` no git.
8. `*handoff` para `@qa-ia`.
9. Roll-out gradual (canary 10% → 50% → 100%) com `@dir-ia` monitorando.

## Definition of Done

- [ ] Relatório de regressão do `@ai-evaluator`.
- [ ] Variante A/B redigida.
- [ ] Eval A/B no golden dataset com Δ por métrica.
- [ ] Variante vencedora commitada (`feat(prompt): {agente} — {alteração}`).
- [ ] Checklist `qa-ia` ✅.
- [ ] Roll-out canary configurado.
