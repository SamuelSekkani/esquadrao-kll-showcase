---
task: revisar-contrato
squad: kll-juridico
owner_agent: jur-contracts
sla_hours: 24
gate: human_approval_required
regulated: true
---

# Task: Revisar contrato recebido

> ⚠️ Área regulada. Gate humano = advogado(a) com OAB ativa.

## Objetivo

Entregar parecer preliminar de revisão de contrato (cláusula a cláusula + tabela de riscos + contrapropostas) em até 24h.

## Trigger

- Cliente envia contrato pelo ClickUp (`Tipo = Revisão de Contrato`).

## Steps

1. `@dir-juridico` carrega contexto + designa advogado(a) responsável (OAB ativa, identificado no ClickUp).
2. `@jur-contracts` recebe contrato e brief.
3. Executa `*revisar` produzindo parecer em `templates/parecer-juridico-padrao.md`.
4. Para cláusulas-padrão KLL desfavoráveis, executa `*contraproposta`.
5. `*handoff` para `@qa-juridico`.
6. `@qa-juridico` valida (disclaimer, base legal, sem cross-contamination).
7. Advogado(a) responsável revisa, assina e libera para cliente.
8. `@comm-gmail` envia.

## Definition of Done

- [ ] Disclaimer KLL no início do parecer.
- [ ] Análise cláusula a cláusula.
- [ ] Tabela de riscos (Alto/Médio/Baixo) com base legal.
- [ ] Contrapropostas redigidas para cláusulas críticas.
- [ ] Checklist `qa-juridico` ✅.
- [ ] Advogado(a) OAB assinou.
- [ ] Trace Langfuse no ClickUp.
