# Guia de uso — `kll-ia`

## Pré-requisitos

- Cliente da KLL com escopo de IA contratado.
- Acesso a Langfuse com workspace do cliente.
- Repositório git para o agente do cliente.
- Acesso à API Anthropic com chave do cliente (ou da KLL com billing repassado).

## Comandos

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos |
| `*architect` | Ativa `@ai-architect` |
| `*prompt` | Ativa `@ai-prompt` |
| `*trainer` | Ativa `@ai-trainer` |
| `*evaluator` | Ativa `@ai-evaluator` |
| `*task {id}` | Executa task |
| `*qa` | Envia ao `@qa-ia` |
| `*handoff` | Próximo agente |
| `*exit` | Sai |

## Fluxo padrão — Criar agente para cliente

```text
1. @ai-architect desenha arquitetura (papéis, comandos, deps) em arquitetura-agente.md
2. @ai-prompt redige skill/system prompt em prompt-template-base.md
3. @ai-trainer monta RAG + dataset de exemplos
4. @ai-evaluator monta eval framework + golden dataset
5. Roda eval inicial
6. @qa-ia valida
7. Cliente sandbox 7 dias
8. Go-live com observabilidade Langfuse ativa
```

## O que NÃO fazer

- Não entregar agente sem eval framework.
- Não publicar prompt sem versionar no git.
- Não usar dados de cliente A para treinar agente do cliente B.
- Não pular eval baseline antes do go-live.
