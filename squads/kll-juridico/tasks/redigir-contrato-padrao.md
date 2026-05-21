---
task: redigir-contrato-padrao
squad: kll-juridico
owner_agent: jur-contracts
sla_hours: 48
gate: human_approval_required
regulated: true
---

# Task: Redigir contrato-padrão

> ⚠️ Área regulada. Gate humano = advogado(a) com OAB ativa.

## Objetivo

Redigir minuta de contrato no padrão KLL (Prestação de Serviços, NDA, Parceria, etc.) adaptada ao caso do cliente, em até 48h.

## Trigger

- Task ClickUp `Tipo = Redação de Contrato` com tipo de contrato e brief do caso.

## Steps

1. `@dir-juridico` carrega contexto + designa advogado(a) responsável.
2. `@jur-contracts` puxa cláusulas-padrão KLL de `data/frameworks.md`.
3. Executa `*redigir {tipo}` produzindo minuta em template apropriado:
   - Prestação de Serviços → `templates/contrato-prestacao-servicos.md`.
   - NDA → `templates/contrato-nda.md`.
4. Executa `*adaptar` ajustando ao caso (partes, objeto, valor, prazo, foro).
5. Marca cláusulas-padrão vs. adaptadas.
6. `*handoff` para `@qa-juridico`.
7. Advogado(a) responsável revisa e libera.

## Definition of Done

- [ ] Disclaimer KLL no início.
- [ ] Minuta completa em template oficial.
- [ ] Cláusulas-padrão KLL marcadas.
- [ ] Cláusulas adaptadas marcadas e justificadas.
- [ ] Checklist `qa-juridico` ✅.
- [ ] Advogado(a) OAB assinou.
- [ ] Trace Langfuse no ClickUp.
