---
task: briefing-campanha-trafego
squad: kll-marketing
owner_agent: mkt-traffic
sla_hours: 8
gate: human_approval_required
---

# Task: Briefing de campanha de tráfego pago

## Objetivo

Entregar briefing executável de campanha Meta Ads ou Google Ads, pronto para subir em conta-teste após aprovação humana, em até 8 horas.

## Trigger

- Task ClickUp com `Tipo = Campanha Tráfego` na folder do cliente.
- Brief preenchido: objetivo de negócio, budget mensal, deadline, plataformas alvo.

## Steps

1. `@dir-marketing` carrega contexto do cliente via `@mem-context-loader`.
2. `@mkt-strategist` → produz brief estratégico curto: objetivo, persona, jornada, ângulo principal.
3. `@mkt-strategist` → `*handoff` para `@mkt-traffic`.
4. `@mkt-traffic` → executa `*briefing` produzindo o briefing completo em `templates/briefing-campanha.md` (objetivo Meta/Google, estrutura de conta, públicos, criativos, budget, KPIs, plano de leitura).
5. `@mkt-traffic` → executa `*pixel` para validar evento de conversão configurado.
6. Handoff para `@qa-marketing`.
7. `@qa-marketing` roda checklist (com atenção especial a pixel e budget).
8. Gate humano no ClickUp.
9. Após aprovação: `@mkt-traffic` sobe a campanha em conta-teste (ou produção, conforme política do cliente).

## Definition of Done

- [ ] Brief estratégico do `@mkt-strategist` concluído.
- [ ] Briefing de campanha completo em `templates/briefing-campanha.md`.
- [ ] Pixel/tag/evento validado.
- [ ] Mapeamento copy→arte→anúncio explícito.
- [ ] Plano de leitura definido (janela + critério de pausa/escala).
- [ ] Checklist `qa-marketing` ✅.
- [ ] Output logado em `/04-Logs-Agentes/{YYYY-MM-DD}/`.
- [ ] Trace Langfuse no ClickUp.
- [ ] Status ClickUp = "Aguardando aprovação humana".
