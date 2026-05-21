---
task: relatorio-mensal-performance
squad: kll-marketing
owner_agent: mkt-analyst
sla_hours: 24
gate: human_approval_required
---

# Task: Relatório mensal de performance

## Objetivo

Entregar relatório consolidado de performance de marketing do cliente referente ao mês fechado, com síntese executiva, KPIs vs. metas e leitura por canal, em até 24 horas após o fechamento do mês.

## Trigger

- Cron job ClickUp: todo dia 3 de cada mês, abre uma task `Tipo = Relatório Mensal` por cliente ativo.
- Pode ser disparada ad-hoc se cliente pedir leitura intermediária.

## Steps

1. `@dir-marketing` carrega contexto do cliente + meta mensal estabelecida via `@mem-context-loader`.
2. `@mkt-analyst` → coleta dados das fontes ativas do cliente (Meta, Google Ads, GA4, GSC, redes orgânicas, CRM).
3. `@mkt-analyst` → executa `*relatorio` produzindo output em `templates/relatorio-performance.md`.
4. `@mkt-analyst` → executa `*anomalia` para identificar pico/queda > 30% e levantar hipóteses.
5. Handoff para `@qa-marketing`.
6. `@qa-marketing` roda checklist (foco em fontes citadas e ausência de cross-contamination).
7. Gate humano no ClickUp.
8. Aprovado: `@comm-gmail` envia ao stakeholder + `@comm-drive` arquiva PDF/MD na pasta do cliente.

## Definition of Done

- [ ] Síntese executiva (3 a 5 bullets) presente.
- [ ] Tabela de KPIs primários com comparação vs. mês anterior e vs. meta.
- [ ] Performance detalhada por canal (orgânico social, paid Meta, paid Google, SEO, e-mail/CRM).
- [ ] Top 3 peças do mês com justificativa quantitativa.
- [ ] Anomalias detectadas marcadas como hipótese (não causa).
- [ ] Pontos para `@mkt-strategist` ao final.
- [ ] Sem dado de outro cliente.
- [ ] Checklist `qa-marketing` ✅.
- [ ] Trace Langfuse no ClickUp.
- [ ] Status ClickUp = "Aguardando aprovação humana".
