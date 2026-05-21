# Template — Fluxo n8n Padrão KLL

> Preenchido pelo `@rpa-developer`. 1 arquivo por workflow. Versionado em git junto com o JSON do workflow.

## Cabeçalho

- **Cliente:** {cliente}
- **Workflow name (padrão KLL):** `{cliente}_{escopo}_v{versao}`
- **Workflow ID n8n:** {}
- **Versão:** 1.0.0
- **Repositório git:** {path}
- **JSON exportado:** {path}
- **Responsáveis:** @rpa-developer (dev) · @rpa-integrator (creds) · @rpa-monitor (obs)
- **Trace ID Langfuse:** {trace_id}

## 1. Trigger

- **Tipo:** Webhook ClickUp / Cron / Manual / outro
- **Payload esperado (schema):**

```json
{
  "trace_id": "string",
  "cliente_id": "string",
  "task_id": "string",
  "payload": { }
}
```

- **Guard de validação:** quais campos validar + comportamento em payload inválido.

## 2. Nodes em ordem

| # | Nome (verbo+objeto) | Tipo n8n | Sistema | Credential | Função |
|---|---|---|---|---|---|

## 3. Erro estruturado

Estratégia de captura por passo crítico. Formato KLL:

```json
{
  "cliente_id": "{cliente}",
  "workflow_id": "{id}",
  "execution_id": "{id}",
  "step": "{node}",
  "error_class": "{tipo}",
  "message": "{}",
  "trace_id": "{langfuse}",
  "retry_attempted": true,
  "timestamp": "{ISO}"
}
```

## 4. Saída

- Drive: `Drive/{cliente}/{area}/{slug}/`
- Gmail: `template-mail-{slug}`
- ClickUp: update status `{}` + comentário

## 5. Credenciais necessárias

Lista para `@rpa-integrator`:

- {credencial 1 — sistema, tipo, escopos}
- {credencial 2}

## 6. Pontos de observabilidade

Pontos para `@rpa-monitor` instrumentar:

- {span Langfuse 1}
- {alerta Telegram 1}
- {health check}

## 7. Diagrama (Mermaid)

```mermaid
flowchart TD
    A[Webhook ClickUp] --> B{Guard: payload válido?}
    B -->|Não| ERR[Erro estruturado + Telegram]
    B -->|Sim| C[Carregar contexto]
    C --> D[Lógica principal]
    D --> E[Saída Drive/Gmail/ClickUp]
    E --> F[Log Langfuse]
```

## 8. Bloco QA + gate humano

- [ ] Checklist `qa-rpa` aplicado
- **Aprovado por:** {Leonardo / cliente}
- **Sandbox 7d:** ✅ / ❌
- **Go-live em:** {data}
