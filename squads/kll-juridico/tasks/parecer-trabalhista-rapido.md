---
task: parecer-trabalhista-rapido
squad: kll-juridico
owner_agent: jur-trabalhista
sla_hours: 24
gate: human_approval_required
regulated: true
---

# Task: Parecer trabalhista rápido

> ⚠️ Área regulada. Gate humano = advogado(a) com OAB ativa.

## Objetivo

Entregar parecer preliminar sobre dúvida trabalhista do cliente, com cenários e estimativa preliminar de custos, em até 24h.

## Trigger

- Task ClickUp `Tipo = Dúvida Trabalhista` com descrição do cenário.

## Steps

1. `@dir-juridico` carrega contexto + designa advogado(a) responsável.
2. `@jur-trabalhista` analisa fatos + documentos.
3. Executa `*parecer` em `templates/parecer-juridico-padrao.md`.
4. Quando aplicável: `*rescisao` calcula estimativa preliminar de verbas (sempre marcada como sujeita a contador + homologação).
5. `*risco` mapeia riscos da decisão proposta.
6. `*handoff` para `@qa-juridico`.
7. Quando envolver cálculos: `@cont-folha` (`kll-contabil`) revisa números.
8. Advogado(a) revisa e assina.

## Definition of Done

- [ ] Disclaimer KLL no início.
- [ ] Fatos relevantes resumidos sem opinião.
- [ ] Questões jurídicas listadas e respondidas com base legal CLT/lei.
- [ ] Cenários (manter / rescindir / acordar) com estimativa preliminar.
- [ ] Riscos classificados.
- [ ] Dados sensíveis (nomes, CPFs) mascarados no log.
- [ ] Checklist `qa-juridico` ✅.
- [ ] Advogado(a) OAB assinou.
- [ ] Trace Langfuse no ClickUp.
