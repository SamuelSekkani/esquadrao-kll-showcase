---
task: definicao-okrs-trimestral
squad: kll-gestao
owner_agent: gest-okr
sla_hours: 72
gate: human_approval_required
---

# Task: Definição de OKRs trimestrais

## Objetivo

Entregar OKRs do próximo trimestre com pirâmide de KPIs ligada + cadência de check-in, em até 72 horas.

## Trigger

- Cron ClickUp: 15 dias antes do início do trimestre (15/dez, 15/mar, 15/jun, 15/set).
- Ad-hoc quando cliente solicita repactuação.

## Steps

1. `@dir-gestao` carrega contexto + diagnóstico mais recente + baseline financeiro/comercial.
2. `@gest-okr` executa `*auditar` nos OKRs anteriores (lições aprendidas).
3. Executa `*definir` produzindo 3 a 5 Objetivos com 3 a 5 KRs cada.
4. Executa `*kpi` montando pirâmide ligada.
5. Executa `*checkin` definindo cadência semanal/quinzenal/mensal.
6. Preenche `templates/okr-trimestral.md`.
7. `*handoff` para `@qa-gestao`.
8. Gate humano (cliente + consultor KLL).

## Definition of Done

- [ ] 3 a 5 Objetivos qualitativos.
- [ ] 3 a 5 KRs quantitativos por Objetivo.
- [ ] KPIs ligados a cada KR.
- [ ] Sponsor por Objetivo + owner por KR.
- [ ] Cadência de check-in configurada no ClickUp.
- [ ] Critério verde/amarelo/vermelho por KR.
- [ ] Checklist `qa-gestao` ✅.
