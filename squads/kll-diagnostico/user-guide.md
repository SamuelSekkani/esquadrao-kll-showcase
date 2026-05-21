# Guia de uso — `kll-diagnostico`

## Pré-requisitos

- Cliente cadastrado em `/clients/{cliente}/`.
- Pacote inicial de contexto: razão social, segmento, faturamento, time, principal entregável, materiais de marca já existentes.
- ClickUp com folder do cliente criado.
- Acordo de confidencialidade ativo (NDA padrão KLL).

## Comandos

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos |
| `*questionnaire` | Ativa `@diag-questionnaire` |
| `*marca360` | Ativa `@diag-marca360` |
| `*strategist` | Ativa `@diag-strategist` |
| `*writer` | Ativa `@diag-writer` |
| `*task entregar-diagnostico-completo` | Executa o fluxo de ponta a ponta |
| `*qa` | Envia para `@qa-diagnostico` |
| `*handoff` | Entrega ao próximo agente |
| `*exit` | Sai do squad |

## Fluxo completo (`entregar-diagnostico-completo`)

```text
1. @diag-questionnaire conduz entrevista (ou recebe formulário preenchido)
2. tabula respostas em templates/questionario-base.md
3. @diag-marca360 lê questionário e preenche templates/framework-marca360.md
4. @diag-strategist propõe abordagem em templates/estrategia-venda-leve-bruta.md
5. @diag-writer consolida em templates/relatorio-diagnostico-kll.md
6. @qa-diagnostico aplica checklist
7. Gate humano (consultor KLL revisa)
8. Apresentação ao cliente
9. @comm-drive arquiva + @comm-gmail entrega versão final em PDF
```

## SLA padrão

- **Diagnóstico simples** (questionário auto-aplicado): 48h.
- **Diagnóstico completo** (entrevista + análise + relatório): 5 dias úteis.

## O que NÃO fazer

- Não pular o questionário — Marca 360° depende dele.
- Não pedir para o `@diag-writer` analisar — ele só consolida.
- Não cruzar respostas entre clientes — sempre carregar contexto isolado.
- Não entregar diagnóstico sem aprovação do consultor humano da KLL.
