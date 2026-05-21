---
task: formular-estrategia-venda
squad: kll-diagnostico
owner_agent: diag-strategist
sla_hours: 24
gate: human_approval_required
---

# Task: Formular estratégia Venda Leve vs. Venda Bruta

## Objetivo

Entregar recomendação estratégica de abordagem de venda para o cliente, amarrada ao Marca 360° e às restrições do cliente.

## Trigger

- `*handoff` recebido de `@diag-marca360`.
- Ou task ClickUp `Tipo = Estratégia de Venda` (cliente já tem Marca 360° atualizado).

## Steps

1. `@diag-strategist` recebe `templates/framework-marca360.md` preenchido + restrições do cliente.
2. Executa `*estrategia` definindo mix Venda Leve/Bruta.
3. Executa `*movimentos` priorizando 3 a 5 ações com prazo (CP / MP / LP) e sponsor.
4. Executa `*risco` mapeando 3 riscos.
5. Preenche `templates/estrategia-venda-leve-bruta.md`.
6. `*handoff` para `@diag-writer`.
7. (Em fluxo completo) segue para `entregar-diagnostico-completo`.

## Definition of Done

- [ ] Recomendação principal com % de mix.
- [ ] Justificativa com 3+ bullets amarrados às camadas do Marca 360°.
- [ ] 3 a 5 movimentos priorizados com prazo e sponsor.
- [ ] 3 riscos mapeados.
- [ ] KPIs de validação propostos.
- [ ] Trace Langfuse no ClickUp.
- [ ] Log no Obsidian.
