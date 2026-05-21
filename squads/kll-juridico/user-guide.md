# Guia de uso — `kll-juridico`

> ⚠️ Área regulada (OAB). Toda entrega final passa por gate humano = advogado(a) habilitado(a) responsável.

## Pré-requisitos

- Cliente cadastrado.
- Contrato vigente entre KLL e cliente cobrindo prestação de assessoria jurídica não-substitutiva.
- Advogado(a) KLL designado(a) para o caso (com OAB ativa) cadastrado(a) no ClickUp.
- Documentos do cliente carregados em ambiente isolado.

## Comandos

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos |
| `*contracts` | Ativa `@jur-contracts` |
| `*trabalhista` | Ativa `@jur-trabalhista` |
| `*empresarial` | Ativa `@jur-empresarial` |
| `*compliance` | Ativa `@jur-compliance` |
| `*task {id}` | Executa task do squad |
| `*qa` | Envia ao `@qa-juridico` |
| `*handoff` | Entrega ao próximo agente |
| `*exit` | Sai do squad |

## Fluxo recomendado — Revisão de contrato

```text
1. Cliente envia contrato → @comm-drive arquiva em pasta confidencial
2. @dir-juridico designa @jur-contracts
3. @jur-contracts roda *revisar (análise cláusula a cláusula + riscos)
4. @qa-juridico valida pelo checklist (com foco em disclaimer + base legal)
5. Advogado(a) KLL revisa e assina o parecer final
6. @comm-gmail entrega ao cliente
```

## O que NÃO fazer

- Não entregar parecer ao cliente sem aprovação do(a) advogado(a) responsável.
- Não responder consulta de outro cliente na mesma sessão.
- Não citar lei sem conferir vigência.
- Não opinar sobre jurisprudência sem referência atual.
