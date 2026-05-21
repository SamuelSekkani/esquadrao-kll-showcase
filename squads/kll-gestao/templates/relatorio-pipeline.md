# Template — Relatório de Pipeline (padrão KLL Lean Funnel)

> Preenchido pelo `@gest-comercial`. 1 arquivo por leitura. Salvar em `Drive/{cliente}/gestao/comercial/{YYYY-MM-DD}/`.

## Cabeçalho

- **Cliente:** {cliente}
- **Data da leitura:** {YYYY-MM-DD}
- **Recorte:** {período analisado}
- **Trace ID Langfuse:** {trace_id}
- **Responsável:** @gest-comercial
- **Fonte:** {CRM + data do export}

## 1. Resumo do pipeline

- **Valor total em pipeline:** R$ {}
- **Nº de oportunidades:** {}
- **Ticket médio:** R$ {}
- **Tempo médio do ciclo:** {dias}

## 2. Funil — KLL Lean Funnel

| Estágio | Nº oport. | Valor (R$) | Tempo médio (dias) | % do total |
|---|---|---|---|---|
| Sinalização | | | | |
| Qualificação | | | | |
| Diagnóstico | | | | |
| Proposta | | | | |
| Negociação | | | | |
| **Fechado ganho** | | | | |
| **Fechado perdido** | | | | |

## 3. Conversão entre estágios

| Transição | Conversão atual | vs. Mês -1 | Benchmark KLL |
|---|---|---|---|
| Sinalização → Qualificação | | | |
| Qualificação → Diagnóstico | | | |
| Diagnóstico → Proposta | | | |
| Proposta → Negociação | | | |
| Negociação → Fechado | | | |
| **Conversão total (Sinalização → Ganho)** | | | |

## 4. Previsão de fechamento

| Mês | Cenário pessimista | Realista | Otimista | Confiança |
|---|---|---|---|---|
| M | | | | Alta/Média/Baixa |
| M+1 | | | | |
| M+2 | | | | |

## 5. Gargalo identificado

- **Estágio:** {}
- **Conversão atual:** {%}
- **Hipótese:** {1 frase}

## 6. Oportunidades em risco

| Oport. (ID) | Estágio | Valor | Dias sem movimento | Sugestão |
|---|---|---|---|---|

## 7. 3 experimentos sugeridos

1. {CP — ação concreta com KPI esperado}
2. {CP/MP}
3. {MP}

## 8. Bloco QA + gate humano

- [ ] Checklist `qa-gestao` aplicado
- **Aprovado por:** {consultor}
- **Comentários:**
