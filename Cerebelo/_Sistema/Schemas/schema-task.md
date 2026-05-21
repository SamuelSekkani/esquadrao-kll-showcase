---
type: schema
schema_id: task
versao: "1.0.0"
aplica_em:
  - "[[02-Squads]]/*/Tasks/*"
mantido_por: "[[02-Squads/kll-ia/Agentes/ai-architect]]"
tags:
  - schema
  - sistema
  - task
---

# Schema A — Task Executada

> [!info] Contexto
> Toda nota em `02-Squads/{squad}/Tasks/{TSK-YYYYMMDD-NNNN}.md` **deve** começar com este front-matter. É o que alimenta o Base [[00-Dashboard/Tasks Ativas]].

## Properties

```yaml
---
type: task
task_id: "TSK-YYYYMMDD-NNNN"
clickup_id: ""
cliente: "[[01-Clientes/{slug-cliente}/CLIENTE]]"
squad: "[[02-Squads/kll-{nome}/README]]"
agente_owner: "[[02-Squads/kll-{nome}/Agentes/{handle}]]"
agentes_envolvidos:
  - "[[02-Squads/kll-{nome}/Agentes/{handle-1}]]"
  - "[[02-Squads/kll-{nome}/Agentes/{handle-2}]]"
qa_agent: "[[02-Squads/kll-{nome}/Agentes/qa-{nome}]]"
status: em-execucao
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
  - {squad}
  - {tipo-demanda}
---
```

## Enums permitidos

| Property | Valores |
|---|---|
| `status` | `backlog`, `em-execucao`, `qa`, `aguardando-aprovacao`, `aprovado`, `reprovado`, `entregue` |
| `prioridade` | `baixa`, `media`, `alta`, `critica` |
| `gate_humano` | `pending`, `approved`, `rejected` |

## Regras

> [!warning] Wikilinks obrigatórios
> Os campos `cliente`, `squad`, `agente_owner`, `agentes_envolvidos`, `qa_agent` **devem** ser wikilinks `[[...]]`. Texto plano quebra os Bases e o grafo.

> [!danger] task_id imutável
> Uma vez emitido pelo `@kll-master`, o `task_id` nunca muda. Renomear quebra histórico do ClickUp e do Langfuse.

## Exemplo completo

Ver [[_Sistema/Templates-Notas/template-task]] para a estrutura completa da nota (front-matter + corpo).

## Backlinks

- [[00-Dashboard/Tasks Ativas]]
- [[_Sistema/Templates-Notas/template-task]]
