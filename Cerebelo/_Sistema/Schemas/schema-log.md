---
type: schema
schema_id: log
versao: "1.0.0"
aplica_em:
  - "[[04-Logs-Agentes]]/{YYYY-MM-DD}/*"
mantido_por: "[[02-Squads/kll-ia/Agentes/ai-evaluator]]"
tags:
  - schema
  - sistema
  - log
---

# Schema D — Log de Execução

> [!info] Contexto
> Toda execução de agente gera 1 log em `04-Logs-Agentes/{YYYY-MM-DD}/{handle}-{task-id}.md`. Logs são **append-only** — nunca editados após emissão.

## Properties

```yaml
---
type: log
agente: "[[02-Squads/kll-{nome}/Agentes/{handle}]]"
handle_raw: "@mkt-copy"
task_id: "TSK-YYYYMMDD-NNNN"
task: "[[02-Squads/kll-{nome}/Tasks/TSK-YYYYMMDD-NNNN]]"
cliente: "[[01-Clientes/{slug-cliente}/CLIENTE]]"
data_execucao: 2026-05-15T14:32:00
duracao_segundos: 0
tokens_input: 0
tokens_output: 0
custo_usd: 0.00
status_execucao: sucesso
trace_langfuse: ""
modelo_llm: "claude-sonnet-4-7"
tags:
  - log
  - {squad-curto}
---
```

## Enums permitidos

| Property | Valores |
|---|---|
| `status_execucao` | `sucesso`, `erro`, `retry`, `timeout` |

## Regras

> [!danger] Append-only
> Logs **nunca** são editados ou deletados. Auditoria depende da imutabilidade. Para corrigir registro errado: emitir log de correção com `status_execucao: retry` e wikilink para o log original.

> [!warning] Sem PII em texto livre
> Corpo do log não pode conter CPF/CNPJ/dados bancários do cliente. Apenas wikilinks (`[[CLIENTE#cnpj]]`) ou hash. Auditoria forense lê o cliente via link.

> [!info] Partição por dia
> Pasta `04-Logs-Agentes/{YYYY-MM-DD}/` — facilita rotação/archive. Após 90 dias, mover para `_archive/`.

## Backlinks

- [[02-Squads/kll-ia/Agentes/ai-evaluator]]
- [[_Sistema/Templates-Notas/template-log]]
