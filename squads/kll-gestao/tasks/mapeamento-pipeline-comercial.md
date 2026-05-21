---
task: mapeamento-pipeline-comercial
squad: kll-gestao
owner_agent: gest-comercial
sla_hours: 48
gate: human_approval_required
---

# Task: Mapeamento de pipeline comercial

## Objetivo

Auditar e organizar o pipeline comercial no CRM do cliente, segundo KLL Lean Funnel, entregando leitura completa + previsão + experimentos sugeridos.

## Trigger

- Task ClickUp `Tipo = Mapeamento Pipeline` em folder do cliente.
- Ou primeiro setup de cliente novo.

## Steps

1. `@dir-gestao` carrega contexto.
2. `@gest-comercial` acessa CRM, valida estágios, reclassifica oportunidades órfãs.
3. Executa `*pipeline` gerando relatório em `templates/relatorio-pipeline.md`.
4. Executa `*previsao` para os próximos 3 meses.
5. Executa `*gargalo` identificando estágio com pior conversão.
6. Executa `*saneamento` listando oportunidades em risco.
7. Propõe 3 experimentos para destravar o gargalo.
8. `*handoff` para `@qa-gestao`.
9. Gate humano.

## Definition of Done

- [ ] Estágios do CRM alinhados ao KLL Lean Funnel.
- [ ] Funil completo com nº, valor e tempo médio por estágio.
- [ ] Conversão entre estágios calculada.
- [ ] Previsão dos próximos 3 meses com nível de confiança.
- [ ] Gargalo identificado + hipótese.
- [ ] 3 experimentos propostos.
- [ ] Checklist `qa-gestao` ✅.
