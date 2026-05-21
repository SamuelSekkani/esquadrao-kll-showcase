---
task: analise-financeira-mensal
squad: kll-gestao
owner_agent: gest-financeiro
sla_hours: 24
gate: human_approval_required
---

# Task: Análise financeira mensal

## Objetivo

Entregar DRE comentada + fluxo de caixa projetado + painel de indicadores do mês fechado, em até 24 horas após o fechamento contábil.

## Trigger

- Cron ClickUp: dia 5 de cada mês.
- Ad-hoc quando consultor KLL pedir leitura intermediária.

## Steps

1. `@dir-gestao` carrega contexto do cliente via `@mem-context-loader`.
2. `@gest-financeiro` puxa export do sistema do cliente (mês corrente + 6 anteriores).
3. Executa `*dre` preenchendo `templates/dre-comentado.md`.
4. Executa `*caixa` projetando 3, 6 e 12 meses.
5. Executa `*indicadores` montando painel.
6. Executa `*cenarios` (otimista/realista/pessimista).
7. `*handoff` para `@qa-gestao`.
8. Gate humano (consultor KLL revisa).
9. `@comm-gmail` envia ao stakeholder + `@comm-drive` arquiva.

## Definition of Done

- [ ] DRE comentada com todas as linhas + comentários nas que destoam.
- [ ] Fluxo de caixa 3/6/12 meses.
- [ ] Painel de indicadores (margem bruta, operacional, líquida, ponto de equilíbrio, runway).
- [ ] 3 cenários.
- [ ] Sem cross-contamination.
- [ ] Checklist `qa-gestao` ✅.
- [ ] Trace Langfuse no ClickUp.
