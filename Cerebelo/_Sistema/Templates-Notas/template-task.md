---
type: task
task_id: "TSK-YYYYMMDD-NNNN"
clickup_id: ""
cliente: "[[01-Clientes/_template-cliente/CLIENTE]]"
squad: "[[02-Squads/kll-marketing/README]]"
agente_owner: "[[02-Squads/kll-marketing/Agentes/mkt-copy]]"
agentes_envolvidos: []
qa_agent: "[[02-Squads/kll-marketing/Agentes/qa-marketing]]"
status: backlog
prioridade: media
sla_horas: 24
tipo_demanda: ""
data_entrada: 2026-05-15
data_entrega_prevista: 2026-05-16
data_entrega_real:
gate_humano: pending
aprovador:
tokens_consumidos: 0
custo_estimado_usd: 0.00
trace_langfuse: ""
tags:
  - task
---

# {Título descritivo da task}

> [!info] Contexto
> Resumo de 1-2 frases do que o cliente pediu (lido do ClickUp).

## Briefing

Bullets do que o agente precisa entregar.

## Contexto do cliente carregado

Pacote carregado pelo [[02-Squads/kll-ia/Agentes/ai-architect|@mem-context-loader]]:

- Tom de voz: ![[01-Clientes/_template-cliente/CLIENTE#tom_voz]]
- Brand color primário: ![[01-Clientes/_template-cliente/CLIENTE#brand_color_primary]]
- Público-alvo: ![[01-Clientes/_template-cliente/CLIENTE#publico_alvo]]

## Frameworks aplicáveis

- [[03-Conhecimento/Frameworks/SB7-StoryBrand]]
- [[03-Conhecimento/Frameworks/Marca-360]]

## Execução

### Passo 1 — {nome}
Saída intermediária.

### Passo 2 — {nome}
Saída intermediária.

## Output entregue

> [!success] Aprovado por [[02-Squads/kll-marketing/Agentes/qa-marketing]] em YYYY-MM-DD
> Pronto para gate humano de [[Leonardo]].

Artefato final salvo em: [[01-Clientes/_template-cliente/07-Entregaveis-Finais/{nome-artefato}]]

## QA — checklist aplicado

- [ ] Item 1 do checklist do squad
- [ ] Item 2
- [ ] Item 3

## Logs de execução

- [[04-Logs-Agentes/2026-05-15/mkt-copy-TSK-YYYYMMDD-NNNN]]
- [[04-Logs-Agentes/2026-05-15/qa-marketing-TSK-YYYYMMDD-NNNN]]

## Decisões e aprendizados

Se algo não-óbvio foi decidido, registrar e linkar para [[03-Conhecimento/Aprendizados/]].
