# Guia de uso — `kll-gestao`

## Pré-requisitos

- Cliente cadastrado com pacote inicial.
- Acesso (via integração ou export) a: sistema contábil/financeiro, CRM, RH/folha (quando aplicável).
- ClickUp folder do cliente.

## Comandos

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos |
| `*financeiro` | Ativa `@gest-financeiro` |
| `*comercial` | Ativa `@gest-comercial` |
| `*pessoas` | Ativa `@gest-pessoas` |
| `*okr` | Ativa `@gest-okr` |
| `*process` | Ativa `@gest-process` |
| `*task {id}` | Executa task do squad |
| `*qa` | Envia ao `@qa-gestao` |
| `*handoff` | Entrega ao próximo agente |
| `*exit` | Sai do squad |

## Exemplo — Fechamento mensal completo de gestão

```text
Dia 3 do mês:
  1. @gest-financeiro → análise financeira mensal (DRE + caixa + indicadores)
  2. @gest-comercial → leitura do pipeline + previsão
  3. @gest-okr → checa avanço dos OKRs do trimestre
  4. @gest-pessoas → entrega leitura do time (se na cadência)
  5. @qa-gestao consolida e revisa
  6. Reunião mensal de gestão com cliente
```

## O que NÃO fazer

- Não cruzar dados entre clientes.
- Não pedir ao `@gest-financeiro` que opine sobre time (delegar a `@gest-pessoas`).
- Não usar `@gest-okr` para criar KPI sem antes ter o OKR — invertido.
