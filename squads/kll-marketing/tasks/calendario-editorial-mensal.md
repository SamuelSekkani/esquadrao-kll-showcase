---
task: calendario-editorial-mensal
squad: kll-marketing
owner_agent: mkt-strategist
sla_hours: 24
gate: human_approval_required
---

# Task: Calendário editorial mensal

## Objetivo

Entregar calendário editorial do mês seguinte (todos os canais orgânicos do cliente), com pauta, formato, canal, data e responsável por peça, em até 24 horas.

## Trigger

- Cron job ClickUp: todo dia 20 do mês corrente, abre uma task `Tipo = Calendário Editorial` por cliente ativo.

## Steps

1. `@dir-marketing` carrega contexto do cliente + relatório do mês anterior (de `@mkt-analyst`) via `@mem-context-loader`.
2. `@mkt-strategist` → executa `*calendario` produzindo grade mensal em `templates/calendario-editorial.md`. Garante: equilíbrio entre Venda Leve e Venda Bruta, datas comemorativas relevantes, pílulas educativas, conteúdo de marca, conteúdo de produto.
3. `@mkt-strategist` → `*handoff` para `@mkt-copy` produzir hooks/headlines preliminares de cada pauta (para o cliente ter prévia do que virá).
4. `@mkt-copy` → entrega hooks resumidos por linha do calendário.
5. Handoff para `@qa-marketing`.
6. `@qa-marketing` roda checklist (foco em aderência à voz, equilíbrio Venda Leve/Bruta e ausência de cross-contamination).
7. Gate humano no ClickUp.
8. Aprovado: `@comm-drive` arquiva calendário + `@comm-gmail` envia ao stakeholder.

## Definition of Done

- [ ] Grade mensal completa (1 linha por peça, com data, canal, formato, pauta, responsável).
- [ ] Distribuição equilibrada Venda Leve/Venda Bruta justificada.
- [ ] Datas comemorativas e sazonais incluídas quando relevantes ao cliente.
- [ ] Hooks/headlines preliminares para cada peça.
- [ ] Aderência total à voz e brand standards do cliente.
- [ ] Sem cross-contamination.
- [ ] Checklist `qa-marketing` ✅.
- [ ] Trace Langfuse no ClickUp.
- [ ] Status ClickUp = "Aguardando aprovação humana".
