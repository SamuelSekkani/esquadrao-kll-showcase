---
task: avaliacao-performance-time
squad: kll-gestao
owner_agent: gest-pessoas
sla_hours: 72
gate: human_approval_required
---

# Task: Avaliação de performance do time

## Objetivo

Entregar matriz 9-box do time + plano por quadrante + auditoria de rituais de RH + mapa de sucessão das posições críticas.

## Trigger

- Task ClickUp `Tipo = Avaliação de Performance` (ciclo semestral/anual).
- Ad-hoc quando consultor KLL/cliente sinaliza risco em alguém.

## Steps

1. `@dir-gestao` carrega contexto + organograma + histórico de avaliações.
2. `@gest-pessoas` coleta dados de performance (entrega) e potencial (engajamento, aprendizado, liderança).
3. Quando autorizado, conduz entrevistas com gestores e 1:1 anônimos com o time.
4. Executa `*9box` posicionando cada pessoa (codinome se sensível).
5. Executa `*rituais` auditando 1:1, feedback, check-in OKR, ciclo de avaliação.
6. Executa `*sucessao` para posições críticas.
7. Executa `*risco` mapeando turnover, single point of failure, conflito.
8. `*handoff` para `@qa-gestao`.
9. Gate humano (consultor KLL + cliente, com confidencialidade reforçada).

## Definition of Done

- [ ] Matriz 9-box preenchida.
- [ ] Critério de alocação documentado.
- [ ] Plano por quadrante (desenvolver/engajar/promover/etc.).
- [ ] Auditoria de rituais com gaps e recomendações.
- [ ] Mapa de sucessão das posições críticas.
- [ ] Riscos imediatos listados.
- [ ] Dados sensíveis usam codinome no Langfuse.
- [ ] Checklist `qa-gestao` ✅.
