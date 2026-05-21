# Guia de uso — `kll-contabil`

> ⚠️ Área regulada (CFC/CRC). Toda entrega externa passa por contador(a) responsável com CRC ativo.

## Pré-requisitos

- Contrato de prestação de serviços contábeis vigente com o cliente.
- Contador(a) responsável (CRC ativo) designado(a) no ClickUp.
- Acesso a sistema contábil/fiscal do cliente (ou export).
- Folder Drive isolado do cliente com `/contabil/`.

## Comandos

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos |
| `*fiscal` | Ativa `@cont-fiscal` |
| `*folha` | Ativa `@cont-folha` |
| `*dre` | Ativa `@cont-dre` |
| `*empresa-aberta` | Ativa `@cont-empresa-aberta` |
| `*task {id}` | Executa task |
| `*qa` | Envia ao `@qa-contabil` |
| `*handoff` | Próximo agente |
| `*exit` | Sai |

## Fluxo padrão — fechamento mensal

```text
Dia 1 do mês:
  @cont-folha processa folha (mês anterior)
Dia 3-5:
  @cont-fiscal apura impostos do mês anterior
Dia 5-7:
  @cont-dre fecha DRE + balanço
Dia 8:
  @qa-contabil consolida
Dia 8-10:
  Contador(a) CRC homologa
Dia 10:
  @comm-drive arquiva + @comm-gmail envia ao cliente
```

## O que NÃO fazer

- Não transmitir SPED/eSocial sem homologação CRC.
- Não opinar sobre planejamento tributário (delegar a `kll-tributario`).
- Não usar legislação sem conferir vigência ao período.
- Não cruzar dados entre clientes.
