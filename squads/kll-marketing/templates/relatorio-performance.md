# Template — Relatório Mensal de Performance

> Preencher uma vez por cliente, por mês fechado. Salvar em `Drive/{cliente}/marketing/relatorios/{YYYY-MM}/`.

## Cabeçalho

- **Cliente:** {cliente}
- **Período:** {01-{MM}-{YYYY} a 30/31-{MM}-{YYYY}}
- **Trace ID Langfuse:** {trace_id}
- **ClickUp Task:** {task_url}
- **Responsável:** @mkt-analyst
- **Aprovado por (humano):** {pendente}

## 1. Síntese executiva

Resumir o mês em 3 a 5 bullets. Cada bullet começa com número.

- {bullet 1 com número-chave}
- {bullet 2}
- {bullet 3}
- {bullet 4 (opcional)}
- {bullet 5 (opcional)}

## 2. KPIs primários

| KPI | Valor mês | vs. mês anterior | vs. meta | Status |
|---|---|---|---|---|
| Alcance único | {} | {} | {} | ✅/⚠️/❌ |
| Engagement rate médio | {} | {} | {} | |
| Seguidores líquidos | {} | {} | {} | |
| Leads gerados | {} | {} | {} | |
| CAC blended | {} | {} | {} | |
| ROAS paid | {} | {} | {} | |
| CTR médio orgânico | {} | {} | {} | |
| CTR médio paid | {} | {} | {} | |
| Tráfego orgânico (sessões) | {} | {} | {} | |
| Taxa de conversão site | {} | {} | {} | |

## 3. Performance por canal

### Orgânico social

| Plataforma | Posts | Alcance | Eng. rate | Top peça |
|---|---|---|---|---|
| Instagram | | | | {peça + métrica} |
| TikTok | | | | |
| LinkedIn | | | | |
| Threads | | | | |
| YouTube Shorts | | | | |

### Paid — Meta Ads

| Campanha | Investido | Resultado (lead/venda) | CPL/CPA | ROAS | Status |
|---|---|---|---|---|---|

### Paid — Google Ads

| Campanha | Investido | Cliques | Conversões | CPA | ROAS |
|---|---|---|---|---|---|

### SEO / Orgânico busca

| Métrica | Valor | vs. mês anterior |
|---|---|---|
| Sessões orgânicas | | |
| Impressões GSC | | |
| Cliques GSC | | |
| CTR médio | | |
| Posição média | | |
| Top 3 queries | {q1, q2, q3} | |

### E-mail / CRM

| Métrica | Valor | vs. mês anterior |
|---|---|---|
| Envios | | |
| Open rate | | |
| Click rate | | |
| Conversões atribuídas | | |

## 4. Top 3 peças do mês

| # | Peça | Canal | Métrica que justifica | Hipótese de porquê funcionou |
|---|---|---|---|---|
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |

## 5. Anomalias detectadas

Listar variações > 30% vs. baseline. Sempre marcar como **hipótese**.

- {Anomalia 1 + dado + hipótese — sempre rotulada como hipótese}
- {Anomalia 2}

## 6. Pontos para `@mkt-strategist`

Perguntas que o dado abre (não respostas). Lista para alimentar próximo ciclo de planejamento.

- {Pergunta 1}
- {Pergunta 2}
- {Pergunta 3}

## 7. Bloco QA (`@qa-marketing`)

- [ ] Síntese executiva presente e quantitativa
- [ ] Tabela de KPIs completa com 3 comparações
- [ ] Sem dados de outro cliente
- [ ] Fontes citadas
- [ ] Anomalias marcadas como hipótese
- [ ] Trace Langfuse registrado
- [ ] Veredito: ✅ / ⚠️ / ❌

## 8. Bloco gate humano

- **Aprovado por:** {nome}
- **Data/hora:** {YYYY-MM-DD HH:MM}
- **Comentários:**
