# Frameworks e padrões — `kll-rpa`

## 1. Stack KLL

| Tipo | Ferramenta | Quando usar |
|---|---|---|
| Primário | n8n (auto-hospedado VPS Hostinger) | Default para qualquer automação |
| Secundário | Make | Cliente já paga / usa Make |
| Secundário | Zapier | Apenas fluxos triviais low-code |
| Estado / triggers | ClickUp | Webhook + custom fields |
| Notificação | Telegram (bot por cliente) | Alertas operacionais |
| Observabilidade | Langfuse | Trace de cada execução |
| Storage | Google Drive | Saída final de arquivos |

## 2. Padrões de nomenclatura n8n

- **Workflow:** `{cliente}_{escopo}_{versao}` (ex.: `acme_vendas-pipeline_v1`)
- **Node:** verbo + objeto (ex.: "Buscar leads ClickUp", "Enviar email Gmail")
- **Credential:** `{cliente}_{servico}` (ex.: `acme_clickup`)
- **Tag:** `cliente:{id}`, `area:{marketing|gestao|...}`, `status:{prod|sandbox}`

## 3. Estrutura recomendada de fluxo

1. **Trigger** (Webhook ClickUp, Cron, Manual, etc.)
2. **Guard / validação de input** (valida payload — payload inválido → erro estruturado + alerta Telegram)
3. **Carregamento de contexto** (HTTP request → `@mem-context-loader` se aplicável)
4. **Lógica principal** (orquestração)
5. **Saída** (Drive / Gmail / ClickUp update)
6. **Log Langfuse** (sempre, mesmo em erro)
7. **Notificação Telegram** (sucesso/falha conforme política)

## 4. Padrão de health check

- Cada fluxo em produção tem um workflow paralelo de health check que roda a cada 5 min.
- Critério: ping no trigger + validação de resposta esperada.
- Falha consecutiva (2 health checks) → alerta Telegram → ClickUp task `Tipo = Incidente RPA`.

## 5. Padrão de credenciais

- Toda credencial via **n8n Credentials Store** (não em variável de ambiente, jamais em texto plano em node).
- OAuth: token refresh automático configurado.
- Senhas / API keys do cliente entram no Vault da KLL e são referenciadas via integração.
- Política de rotação: 90 dias.

## 6. Padrão de erro estruturado

Toda falha em fluxo é capturada e estruturada como:

```json
{
  "cliente_id": "{cliente}",
  "workflow_id": "{id}",
  "execution_id": "{id}",
  "step": "{nome do node que falhou}",
  "error_class": "{tipo}",
  "message": "{}",
  "trace_id": "{langfuse}",
  "retry_attempted": true,
  "timestamp": "{ISO}"
}
```

## 7. Observabilidade — Langfuse

- Toda execução de fluxo gera um trace.
- Trace name: `{workflow}-{execution_id}`.
- Span por node relevante (não por todos — focado em LLM call, HTTP request relevante, decisão).
- Métricas: latência total, custo (quando LLM), taxa de erro.
