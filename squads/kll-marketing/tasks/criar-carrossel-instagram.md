---
task: criar-carrossel-instagram
squad: kll-marketing
owner_agent: mkt-strategist
sla_hours: 24
gate: human_approval_required
---

# Task: Criar carrossel de Instagram

## Objetivo

Entregar um carrossel pronto para publicação no Instagram do cliente, com estratégia → copy → arte → adaptação social → QA, em até 24 horas.

## Trigger

- Task ClickUp com `Tipo = Carrossel Instagram` na folder do cliente.
- `@kll-master` (via MCP ClickUp) → `@dir-marketing`.
- Brief preenchido: tema, objetivo, KPI, deadline, voz reforçada (se diferente do padrão do cliente).

## Steps

1. `@dir-marketing` carrega pacote de contexto do cliente via `@mem-context-loader`.
2. `@mkt-strategist` → produz brief estratégico usando `*brief` (ângulo + framework + estrutura de 8 a 10 slides + KPI primário).
3. `@mkt-strategist` → `*handoff` para `@mkt-copy`.
4. `@mkt-copy` → produz copy de cada slide com `*body` (hooks no slide 1 e 2, body intermediário, CTA no último). Quando brief pedir, gera variantes A/B.
5. `@mkt-copy` → `*handoff` para `@mkt-art-director`.
6. `@mkt-art-director` → produz direção visual por slide + prompt(s) IA generativa quando aplicável.
7. `@mkt-art-director` → `*handoff` para `@mkt-social`.
8. Designer humano ou pipeline de geração executa as artes (fora deste fluxo de agente; arte volta como ativo no Drive).
9. `@mkt-social` → adapta caption final, hashtag set, alt text, agendamento — em `templates/carrossel-instagram.md`.
10. Handoff para `@qa-marketing` (L3).
11. `@qa-marketing` roda `checklists/qa-marketing.md`.
12. Se ✅: status ClickUp → "Aguardando aprovação humana".
13. Humano aprova → `@comm-drive` arquiva ativos + `@comm-clickup` move task → "Entregue".

## Definition of Done

- [ ] Brief estratégico fechado, com framework justificado.
- [ ] Copy de todos os slides (incluindo capa e CTA) aprovada pelo `@mkt-copy`.
- [ ] Direção visual + prompts IA entregues pelo `@mkt-art-director`.
- [ ] Adaptação social (caption, hashtags, alt text, agendamento) entregue pelo `@mkt-social`.
- [ ] Output completo em `templates/carrossel-instagram.md`.
- [ ] Checklist `qa-marketing` 100% ✅ ou status `CONCERNS` com nota.
- [ ] Output logado em `/04-Logs-Agentes/{YYYY-MM-DD}/`.
- [ ] Trace Langfuse registrado no ClickUp.
- [ ] Status ClickUp = "Aguardando aprovação humana".
