---
task: estruturar-planejamento-anual
squad: kll-tributario
owner_agent: trib-planning
sla_hours: 360
gate: human_approval_required
regulated: true
high_criticality: true
sandbox_days: 30
---

# Task: Estruturar planejamento tributário anual

> ⚠️ Regulada + alta criticidade. Sandbox 30 dias obrigatório.

## Objetivo

Entregar planejamento tributário completo para o cliente para o exercício seguinte (regime + elisão + recovery + cronograma de obrigações), com sandbox de 30 dias declarado.

## Trigger

- Cron ClickUp: 1º de outubro de cada ano para o exercício seguinte.
- Ad-hoc quando cliente sinalizar mudança estrutural.

## Steps

1. `@dir-tributario` carrega contexto + designa painel (OAB tributarista + CRC contador + Leonardo + Gustavo).
2. `@trib-planning` executa `*simular` (task `simular-regime-tributario` como sub-task).
3. `@trib-elisao` executa `*mapear` identificando oportunidades de elisão lícita.
4. `@trib-recovery` executa `*auditar` mapeando créditos recuperáveis dos últimos 5 anos.
5. (Quando aplicável) `@trib-internacional` executa `*modelar` para cenários internacionais — apenas modelagem.
6. `@trib-planning` consolida em `templates/planejamento-tributario-anual.md`.
7. Declara sandbox 30 dias com caso-teste.
8. `*handoff` para `@qa-tributario`.
9. Tributarista OAB revisa, assina.
10. Sandbox 30 dias: dias 0–15 simulação, 15–30 painel.
11. Painel go/no-go dia 30 → aplicar em cliente real.

## Definition of Done

- [ ] Disclaimer KLL tributário.
- [ ] Sub-tasks fechadas: regime, elisão, recovery, (opcional) internacional.
- [ ] Planejamento consolidado.
- [ ] Sandbox 30 dias com caso-teste + painel definido.
- [ ] Riscos classificados.
- [ ] Checklist `qa-tributario` ✅.
- [ ] Tributarista OAB assinou.
- [ ] Painel completo agendado.
- [ ] Trace Langfuse no ClickUp.
