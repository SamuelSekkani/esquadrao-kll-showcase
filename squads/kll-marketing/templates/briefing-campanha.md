# Template — Briefing de Campanha (Paid)

> Preencher uma vez por campanha, antes de subir em produção. Salvar em `Drive/{cliente}/marketing/campanhas/{YYYY-MM}-{slug}/`.

## Cabeçalho

- **Cliente:** {cliente}
- **Campanha:** {nome}
- **Plataforma:** Meta Ads / Google Ads / ambos
- **Trace ID Langfuse:** {trace_id}
- **ClickUp Task:** {task_url}
- **Responsáveis:** @mkt-strategist (brief) · @mkt-traffic (execução)

## 1. Bloco estratégico (`@mkt-strategist`)

- **Objetivo de negócio:** {1 frase}
- **Objetivo de marketing:** {lead, venda, awareness, retargeting}
- **Persona-alvo:** {nome + descrição em 3 linhas}
- **Estágio na jornada:** ToFu / MoFu / BoFu
- **Abordagem (Venda Leve / Venda Bruta):** {com justificativa em 1 linha}
- **Mensagem central:** {1 frase}
- **Diferenciais do cliente a usar:** {bullets}

## 2. Bloco de execução (`@mkt-traffic`)

### Estrutura de conta

| Campanha | Objetivo nativo (Meta/Google) | Conjuntos/Grupos | Anúncios |
|---|---|---|---|

> Padrão de nomenclatura KLL: `{cliente}_{plataforma}_{objetivo}_{publico}_{criativo}_{data}`.

### Públicos

| Tipo | Definição | Origem | Tamanho estimado |
|---|---|---|---|
| Frio | | | |
| Lookalike | | | |
| Retargeting | | | |
| Exclusões | | | |

### Mapa criativos

| Anúncio | Copy ref. | Arte ref. | Ângulo testado | Hipótese |
|---|---|---|---|---|

### Budget

- **Total da campanha:** R$ {valor}
- **Diário:** R$ {valor}
- **Alocação por etapa:** ToFu {x}% · MoFu {y}% · BoFu {z}%

### KPIs e metas

| KPI | Meta | Benchmark categoria |
|---|---|---|
| CPL | | |
| CPA | | |
| ROAS | | |
| CTR | | |
| Frequência | | |

### Pixel / tag / evento de conversão

- [ ] Pixel Meta instalado e validado
- [ ] Tag GA4 / Google Ads validada
- [ ] Evento de conversão correto mapeado (`{evento}`)
- [ ] CAPI (Meta) configurada quando aplicável

### Plano de leitura

- **Janela de aprendizado:** {N dias}
- **Critério de pausa:** {ex.: CPL > 1,5× meta em 4 dias consecutivos}
- **Critério de escala:** {ex.: ROAS estável > 1,3× meta por 7 dias → +20% budget/dia}
- **Critério de refresh de criativo:** {ex.: frequência > 3,5}

## 3. Bloco QA (`@qa-marketing`)

- [ ] Brief estratégico completo
- [ ] Estrutura de conta nomeada no padrão KLL
- [ ] Mapeamento copy→arte→anúncio explícito
- [ ] Pixel/tag validado
- [ ] Plano de leitura objetivo
- [ ] Sem público de outro cliente
- [ ] Veredito: ✅ / ⚠️ / ❌

## 4. Bloco gate humano

- **Aprovado por:** {nome}
- **Data/hora:** {YYYY-MM-DD HH:MM}
- **Decisão:** ✅ subir em produção / 🧪 subir em teste / ❌ reprovado
- **Comentários:**
