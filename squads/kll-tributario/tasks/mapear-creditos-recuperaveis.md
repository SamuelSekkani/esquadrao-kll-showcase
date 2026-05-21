---
task: mapear-creditos-recuperaveis
squad: kll-tributario
owner_agent: trib-recovery
sla_hours: 240
gate: human_approval_required
regulated: true
high_criticality: true
sandbox_days: 30
---

# Task: Mapear créditos tributários recuperáveis

> ⚠️ Área regulada + alta criticidade. Gate humano = tributarista OAB + CRC. **Sandbox 30 dias** antes de pedido administrativo/judicial.

## Objetivo

Auditar 5 anos de histórico fiscal do cliente, mapear créditos recuperáveis, calcular valor atualizado, documentar tese jurídica por crédito.

## Trigger

- Task ClickUp `Tipo = Recuperação de Créditos`.

## Steps

1. `@dir-tributario` carrega contexto + designa tributarista OAB.
2. `@trib-recovery` puxa histórico fiscal (5 anos).
3. (Se necessário) `@trib-software-bridge` traz dados do software do Gustavo.
4. Executa `*auditar` mapeando créditos por tipo.
5. Para cada crédito: `*calcular`, `*tese`, `*documentos`.
6. Preenche `templates/mapa-creditos.md`.
7. Declara sandbox 30 dias.
8. `*handoff` para `@qa-tributario`.
9. Tributarista OAB revisa.
10. Painel sandbox.
11. Aprovado: pedido administrativo/judicial conduzido pelo(a) tributarista OAB (fora do escopo do agente).

## Definition of Done

- [ ] Disclaimer KLL tributário.
- [ ] Auditoria de 5 anos completa.
- [ ] Créditos mapeados por tipo (PIS/COFINS, ICMS-ST, INSS, outros).
- [ ] Cálculo com atualização Selic.
- [ ] Tese jurídica por crédito (lei + julgado + ano).
- [ ] Prazo prescricional conferido.
- [ ] Risco jurisprudencial e estabilidade do entendimento sinalizados.
- [ ] Documentos necessários listados.
- [ ] Sandbox 30 dias declarado.
- [ ] Checklist `qa-tributario` ✅.
- [ ] Tributarista OAB revisou.
