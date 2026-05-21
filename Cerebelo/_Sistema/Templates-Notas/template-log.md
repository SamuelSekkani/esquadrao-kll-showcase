---
type: log
agente: "[[02-Squads/kll-{nome}/Agentes/{handle}]]"
handle_raw: "@xxx-xxx"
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
---

# Log — `{handle}` × `TSK-YYYYMMDD-NNNN`

> [!warning] Append-only
> Este arquivo nunca é editado. Para correção, criar novo log com `status_execucao: retry` linkando este.

## Resumo

1-2 frases do que foi executado. Sem PII.

## Inputs (referências)

- Pacote de contexto: ![[01-Clientes/{slug-cliente}/CLIENTE#tom_voz]]
- Task de origem: [[02-Squads/kll-{nome}/Tasks/TSK-YYYYMMDD-NNNN]]

## Outputs (referências)

- Artefato gerado: [[01-Clientes/{slug-cliente}/0X-area/{nome}]]
- Próximo passo: encaminhado para [[02-Squads/kll-{nome}/Agentes/qa-{nome}]]

## Telemetria

| Métrica | Valor |
|---|---|
| Duração | `duracao_segundos` |
| Tokens input | `tokens_input` |
| Tokens output | `tokens_output` |
| Custo (USD) | `custo_usd` |
| Trace Langfuse | `trace_langfuse` |

## Observações

Algo digno de virar [[03-Conhecimento/Aprendizados/]]? Linkar aqui.
