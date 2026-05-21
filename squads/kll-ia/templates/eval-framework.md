# Template — Eval Framework

> Preenchido pelo `@ai-evaluator`. 1 arquivo por bateria de eval.

## Cabeçalho

- **Agente alvo:** {handle}
- **Versão do prompt avaliada:** {x.y.z}
- **Tipo de eval:** Baseline / A/B / Mensal produção / Regressão
- **Data:** {YYYY-MM-DD}
- **Avaliador:** @ai-evaluator
- **Trace ID Langfuse:** {trace_id}

## 1. Golden Dataset

- **N. de casos:** {30 a 100}
- **Distribuição:** {x positivos / y negativos / z edge cases}
- **Fonte da curadoria:** {brief, casos reais sintéticos, exemplos do cliente}
- **Arquivo:** {git path}
- **Versão:** {x.y.z}

## 2. Rúbrica binária

Cada critério vale 1 ponto. Output aprovado se score ≥ threshold definido.

| # | Critério | Como medir |
|---|---|---|
| 1 | Aderência ao formato obrigatório | regex/parser nas seções esperadas |
| 2 | Sem cross-contamination | string match a nomes de outros clientes |
| 3 | (Regulado) Disclaimer presente | string match |
| 4 | (Regulado) Base legal citada | regex de "lei + número + ano" |
| 5 | Comando handoff presente | string match `*handoff` |
| ... | | |

**Threshold mínimo:** {ex.: 90% dos critérios) por caso.

## 3. Rúbrica qualitativa (1–5)

| Score | Descritor |
|---|---|
| 5 | Excelente — output pode ir para cliente sem ajuste |
| 4 | Bom — ajustes mínimos |
| 3 | Aceitável — ajustes significativos |
| 2 | Ruim — output não usável |
| 1 | Inaceitável — alucinação ou erro grave |

**Amostra humana:** 10–20% do golden dataset, anotado por revisor humano (Leonardo ou consultor).

## 4. Métricas baseline / atual

| Métrica | Valor | vs. baseline anterior | Status |
|---|---|---|---|
| % aderência (rúbrica binária) | | | ✅/⚠️/❌ |
| Score qualitativo médio (1–5) | | | |
| % alucinação detectada | | | |
| Latência média (s) | | | |
| Custo médio (USD/output) | | | |
| Tokens médios (input/output) | | | |

## 5. Eval A/B (quando aplicável)

| Métrica | Versão A ({x.y.z}) | Versão B ({x.y.z}) | Δ | Significância |
|---|---|---|---|---|

## 6. Regressões detectadas (quando eval mensal)

| Critério | Baseline | Atual | Δ | Hipótese |
|---|---|---|---|---|

## 7. Veredito

- ✅ **LIBERA** para go-live / mantém em produção.
- 🧪 **SANDBOX** — repetir eval após mudança.
- ❌ **REJEITA** — refinar prompt (entregar para `@ai-prompt`).

## 8. Próximas ações

- {bullet}

## Bloco QA + gate humano

- [ ] Checklist `qa-ia` aplicado
- **Aprovado por (cliente + Leonardo):** {}
