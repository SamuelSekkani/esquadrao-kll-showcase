---
task: simular-regime-tributario
squad: kll-tributario
owner_agent: trib-planning
sla_hours: 120
gate: human_approval_required
regulated: true
high_criticality: true
sandbox_days: 30
---

# Task: Simular regime tributário

> ⚠️ Área regulada + alta criticidade. Gate humano = tributarista OAB. **Sandbox 30 dias** antes de cliente real.

## Objetivo

Simular 3 cenários (Simples / Presumido / Real) para um cliente, recomendar regime preliminar, declarar plano de sandbox de 30 dias.

## Trigger

- Task ClickUp `Tipo = Simulação Tributária`.
- Ou parte do fluxo `estruturar-planejamento-anual`.

## Steps

1. `@dir-tributario` carrega contexto + designa tributarista OAB e contador(a) CRC.
2. `@trib-planning` puxa histórico fiscal e projeção de receita do cliente.
3. (Quando necessário) `@trib-software-bridge` traz dados do software do Gustavo.
4. Executa `*simular` produzindo 3 cenários em `templates/simulacao-regime.md`.
5. Executa `*comparar` (tabela dimensão × cenário).
6. Executa `*sandbox` declarando plano 30 dias.
7. `*handoff` para `@qa-tributario`.
8. Tributarista OAB revisa e assina.
9. Sandbox 30 dias inicia.
10. Painel (OAB + CRC + Leonardo + Gustavo) go/no-go no dia 30.

## Definition of Done

- [ ] Disclaimer KLL tributário.
- [ ] 3 cenários completos com base legal.
- [ ] Tabela comparativa.
- [ ] Recomendação preliminar com justificativa.
- [ ] Plano de sandbox 30 dias declarado.
- [ ] Riscos classificados.
- [ ] Checklist `qa-tributario` ✅.
- [ ] Tributarista OAB assinou.
- [ ] Trace Langfuse no ClickUp.
- [ ] Status ClickUp = "Sandbox iniciado".
