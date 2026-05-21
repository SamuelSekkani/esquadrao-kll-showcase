# Template — DRE Comentada (padrão KLL)

> Preenchido pelo `@gest-financeiro`. 1 arquivo por mês fechado. Salvar em `Drive/{cliente}/gestao/financeiro/{YYYY-MM}/`.

## Cabeçalho

- **Cliente:** {cliente}
- **Mês de referência:** {MM/YYYY}
- **Trace ID Langfuse:** {trace_id}
- **ClickUp Task:** {url}
- **Responsável:** @gest-financeiro
- **Fonte:** {sistema contábil/financeiro + data do export}

## 1. DRE — Visão consolidada

| Linha | R$ Mês | % Receita | vs. Mês -1 | vs. Orçado | Comentário |
|---|---|---|---|---|---|
| Receita Bruta | | | | | |
| (-) Deduções | | | | | |
| **Receita Líquida** | | | | | |
| (-) CMV / CSV | | | | | |
| **Margem Bruta** | | | | | |
| (-) Despesas Operacionais | | | | | |
| (-) Despesas Adm. | | | | | |
| **EBITDA** | | | | | |
| (-) Resultado Financeiro | | | | | |
| (-) Impostos sobre Lucro | | | | | |
| **Resultado Líquido** | | | | | |

> Comentário só onde a linha destoa (>20% vs. mês anterior, vs. orçado, ou anomalia).

## 2. DRE por linha de negócio (se aplicável)

| Linha de negócio | Receita | Custo direto | Margem | % do total |
|---|---|---|---|---|

## 3. Painel de saúde

| Indicador | Valor | vs. Mês -1 | vs. Meta | Status |
|---|---|---|---|---|
| Margem Bruta % | | | | ✅/⚠️/❌ |
| Margem Operacional % | | | | |
| Margem Líquida % | | | | |
| Ponto de Equilíbrio (R$) | | | | |
| Runway (meses de caixa) | | | | |
| Burn mensal | | | | |
| Ticket médio | | | | |
| CAC | | | | |
| LTV | | | | |
| LTV/CAC | | | | |
| CAC Payback (meses) | | | | |

## 4. Fluxo de caixa projetado

| Mês | Saldo inicial | Entradas | Saídas | Saldo final |
|---|---|---|---|---|
| M+1 | | | | |
| M+2 | | | | |
| M+3 | | | | |
| M+6 | | | | |
| M+12 | | | | |

## 5. Cenários

| Cenário | Premissa principal | Resultado Líquido proj. | Runway |
|---|---|---|---|
| Otimista | | | |
| Realista | | | |
| Pessimista | | | |

## 6. Alertas

- {ex.: linha X cresceu Y% — investigar}

## 7. Bloco QA + gate humano

- [ ] Checklist `qa-gestao` aplicado
- **Aprovado por:** {consultor}
- **Comentários:**
