# Template — Alerta Telegram

> Preenchido pelo `@rpa-monitor`. 1 arquivo por workflow (ou conjunto).

## Cabeçalho

- **Cliente:** {cliente}
- **Workflow alvo:** {workflow_name}
- **Canal Telegram (chat_id):** {}
- **Bot:** {nome}
- **Trace ID Langfuse:** {trace_id}
- **Responsável:** @rpa-monitor

## 1. Política de alerta

| Evento | Severidade | Disparar alerta? | Anti-flood |
|---|---|---|---|
| Sucesso de execução | INFO | Conforme combinado com cliente | Resumo diário, não por execução |
| Falha de execução | SEV2 | Sempre | Máx. 5/h por workflow (depois agrupa) |
| Falha de integração externa (5xx persistente) | SEV1 | Sempre | Sem anti-flood — alertar todas |
| Health check falhou (2 ciclos) | SEV1 | Sempre | Sem anti-flood |
| Erro de autenticação OAuth | SEV1 | Sempre | Sem anti-flood |
| Credencial perto de vencer (7d) | INFO | Sempre | Uma vez por credencial |

## 2. Templates de mensagem

### Falha de execução (SEV2)

```text
⚠️ [{cliente}] {workflow_name}
Falha em: {step}
Execution: {execution_id}
Trace: {langfuse_url}
Mensagem: {error_message}
```

### Falha SEV1

```text
🚨 [{cliente}] {workflow_name} — SEV1
{tipo_de_falha}
Trace: {langfuse_url}
Ação imediata: {sugerida}
```

### Health check falhou

```text
🩺 [{cliente}] Health check FALHOU 2x consecutivos
Workflow: {workflow_name}
Última verificação OK: {timestamp}
Trace: {langfuse_url}
Task incidente aberta: {clickup_url}
```

### Credencial expirando

```text
🔑 [{cliente}] Credencial {nome} vence em 7 dias
Rotação prevista para: {data}
Responsável: {pessoa}
```

## 3. Mascaramento de PII

Toda mensagem mascara: CPF, CNPJ (parcial), e-mails completos, valores monetários acima de R$ 10k. Mantém o que for necessário para debug (workflow_name, step, trace_id).

## 4. Escalonamento on-call (quando combinado com cliente)

| Severidade | Resposta esperada | Escalonamento |
|---|---|---|
| INFO | Sem ação imediata | — |
| SEV2 | Em 4h úteis | Após 1h sem ack: notificar `@dir-rpa` |
| SEV1 | Em 30 min (24/7) | Após 15 min sem ack: notificar Leonardo |

## 5. Bloco QA + gate humano

- [ ] Checklist `qa-rpa` aplicado
- [ ] Política de alerta validada com cliente
- **Aprovado por:** {Leonardo / cliente}
