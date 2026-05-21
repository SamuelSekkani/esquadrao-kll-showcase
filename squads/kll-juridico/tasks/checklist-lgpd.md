---
task: checklist-lgpd
squad: kll-juridico
owner_agent: jur-compliance
sla_hours: 48
gate: human_approval_required
regulated: true
---

# Task: Aplicar checklist LGPD

> ⚠️ Área regulada. Gate humano = advogado(a) OAB + DPO do cliente quando houver.

## Objetivo

Auditar aderência do cliente à LGPD, entregando checklist preenchido, gaps mapeados e plano de ação priorizado.

## Trigger

- Task ClickUp `Tipo = LGPD Audit`.
- Ou parte de programa de compliance maior.

## Steps

1. `@dir-juridico` carrega contexto + designa advogado(a) e identifica DPO (se houver).
2. `@jur-compliance` recebe mapeamento atual de processos que tratam dados pessoais (ou conduz coleta preliminar via entrevistas).
3. Executa `*lgpd` preenchendo `templates/checklist-lgpd.md`.
4. Para cada item: status (Conforme / Parcial / Não conforme), evidência, gap, ação sugerida com prazo.
5. Identifica se cliente precisa nomear DPO/Encarregado (quando ainda não tem).
6. `*handoff` para `@qa-juridico`.
7. Advogado(a) revisa + DPO valida.

## Definition of Done

- [ ] Disclaimer KLL no início.
- [ ] 100% dos itens do checklist preenchidos.
- [ ] Gaps classificados (Crítico/Alto/Médio/Baixo).
- [ ] Plano de ação com sponsor e prazo.
- [ ] Recomendação sobre DPO (mantém / nomear).
- [ ] Checklist `qa-juridico` ✅.
- [ ] Advogado(a) OAB assinou.
- [ ] Trace Langfuse no ClickUp.
