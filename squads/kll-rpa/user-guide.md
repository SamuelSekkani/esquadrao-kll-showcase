# Guia de uso — `kll-rpa`

## Pré-requisitos

- Cliente com escopo RPA contratado.
- VPS n8n com workspace isolado do cliente.
- Credenciais dos sistemas a integrar em vault seguro (não no código n8n).
- Bot Telegram do cliente configurado para alertas.
- Workspace Langfuse do cliente ativo.

## Comandos

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos |
| `*developer` | Ativa `@rpa-developer` |
| `*integrator` | Ativa `@rpa-integrator` |
| `*monitor` | Ativa `@rpa-monitor` |
| `*task {id}` | Executa task |
| `*qa` | Envia ao `@qa-rpa` |
| `*handoff` | Próximo agente |
| `*exit` | Sai |

## Fluxo padrão — Automatizar um processo

```text
1. @gest-process (kll-gestao) entrega POP com passos 🤖 marcados
2. @rpa-developer constrói fluxo n8n
3. @rpa-integrator configura integrações de API/webhook/OAuth
4. @rpa-monitor configura observabilidade (Langfuse + Telegram alerts + health check)
5. Sandbox 7 dias com dados-teste
6. @qa-rpa valida
7. Go-live com cliente
8. Monitoramento contínuo
```

## O que NÃO fazer

- Não subir fluxo em produção sem health check configurado.
- Não usar credenciais em texto plano no n8n — sempre via Vault/Credentials.
- Não compartilhar workspace n8n entre clientes.
- Não autenticar OAuth com conta pessoal — sempre conta de serviço do cliente.
