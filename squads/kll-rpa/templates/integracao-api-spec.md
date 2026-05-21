# Template — Spec de Integração API

> Preenchido pelo `@rpa-integrator`. 1 arquivo por integração externa.

## Cabeçalho

- **Cliente:** {cliente}
- **Sistema externo:** {nome + versão}
- **Finalidade:** {1 frase}
- **Workflow consumidor:** {workflow_name n8n}
- **Trace ID Langfuse:** {trace_id}
- **Responsável:** @rpa-integrator

## 1. Endpoint(s)

| Método | URL | Path params | Query params | Body schema | Resposta esperada |
|---|---|---|---|---|---|

## 2. Autenticação

- **Tipo:** OAuth 2.0 / API key / Basic / JWT
- **Token endpoint (OAuth):** {}
- **Escopos requeridos:** {}
- **Refresh:** automático (sim/não) + estratégia
- **Onde armazenado:** n8n Credentials Store — credential name `{cliente}_{servico}`

## 3. Rate limits

- **Limite oficial:** {ex.: 60 req/min}
- **Estratégia de throttling:** {fila / sleep / token bucket}
- **Comportamento em 429:** {retry com backoff}

## 4. Idempotência

- **Operação destrutiva (POST/PUT/DELETE)?** Sim / Não
- **Campo de idempotência:** {ex.: `Idempotency-Key`}
- **Política de geração da chave:** {UUID por request, hash do payload, etc.}

## 5. Retry

- **Tentativas:** máx. 5
- **Backoff:** exponencial (1s, 2s, 4s, 8s, 16s)
- **Jitter:** sim (±20%)
- **Condições para retry:** códigos HTTP {5xx, 429, timeout}
- **Condições para abortar:** {4xx exceto 429, erro de autenticação}

## 6. Webhook (se aplicável)

- **URL receiver:** {n8n webhook URL}
- **Assinatura:** HMAC-SHA256 com secret `{nome}`
- **Header de assinatura:** `X-Signature`
- **Validação:** comparar `hmac_sha256(secret, body)` com header — recusar se diferente.
- **Payload esperado (schema):**

```json
{ }
```

## 7. Política de rotação

- **Frequência:** 90 dias.
- **Processo:** {quem aciona, como gera nova credencial, como atualiza no Vault, como atualiza no n8n}.
- **Notificação:** Telegram 7 dias antes do vencimento (configurado por `@rpa-monitor`).

## 8. Mapeamento de erros (HTTP → ação)

| HTTP | Ação | Alerta |
|---|---|---|
| 2xx | Sucesso | — |
| 400 | Abortar + log + Telegram | Sim (sev2) |
| 401 | Refresh OAuth + retry; se persistir, alerta sev1 | Sim (sev1) |
| 403 | Abortar + alerta sev1 | Sim (sev1) |
| 404 | Logar + decidir caso a caso | Conforme |
| 409 | Conflito — tratar conforme idempotência | — |
| 429 | Retry com backoff | Sim se persistir |
| 5xx | Retry com backoff | Sim se persistir |

## 9. Teste em sandbox

- [ ] Pull de dado leitura — OK
- [ ] Push de dado escrita (em ambiente teste do provedor) — OK
- [ ] Simulação de 429 — retry funcionou
- [ ] Simulação de 401 — refresh funcionou (se OAuth)
- [ ] Webhook assinatura inválida → recusado

## Bloco QA + gate humano

- [ ] Checklist `qa-rpa` aplicado
- **Aprovado por:** {Leonardo / cliente}
