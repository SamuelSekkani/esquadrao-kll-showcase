---
task: entregar-diagnostico-completo
squad: kll-diagnostico
owner_agent: diag-writer
sla_hours: 120
gate: human_approval_required
---

# Task: Entregar diagnóstico completo (ponta a ponta)

## Objetivo

Orquestrar os 4 agentes do squad e entregar o relatório de diagnóstico KLL completo (versão executiva + completa) ao cliente, em 5 dias úteis.

## Trigger

- Task ClickUp `Tipo = Diagnóstico Completo` em folder de cliente novo, ou reavaliação periódica.

## Steps

1. `@dir-diagnostico` carrega pacote inicial via `@mem-context-loader` e cria sub-tasks no ClickUp.
2. Sub-task 1 → `aplicar-questionario-diagnostico` (`@diag-questionnaire`).
3. Sub-task 2 → `gerar-relatorio-marca360` (`@diag-marca360`).
4. Sub-task 3 → `formular-estrategia-venda` (`@diag-strategist`).
5. Sub-task 4 → consolidação (`@diag-writer`):
   - `*relatorio` consolidado.
   - `*executivo` (versão 1 página).
   - `*coerencia` final.
6. `*handoff` para `@qa-diagnostico`.
7. `@qa-diagnostico` aplica `checklists/qa-diagnostico.md`.
8. Gate humano (consultor KLL responsável).
9. Apresentação ao cliente agendada.
10. `@comm-drive` arquiva versão final + `@comm-gmail` envia para o stakeholder.

## Definition of Done

- [ ] Sub-tasks 1 a 4 fechadas com seus respectivos DoDs.
- [ ] Relatório completo em `templates/relatorio-diagnostico-kll.md`.
- [ ] Versão executiva de 1 página.
- [ ] Checklist `qa-diagnostico` ✅.
- [ ] Consultor humano da KLL aprovou.
- [ ] PDF arquivado em `Drive/{cliente}/diagnostico/{YYYY-MM-DD}/`.
- [ ] Status ClickUp = "Entregue".
- [ ] Trace Langfuse no ClickUp.
