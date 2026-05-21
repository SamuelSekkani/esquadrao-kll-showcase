# Template — Carrossel Instagram

> Preencher uma vez por carrossel, por cliente, por trace. Salvar em `Drive/{cliente}/marketing/carrosseis/{YYYY-MM-DD}-{slug}/`.

## Cabeçalho

- **Cliente:** {cliente}
- **Trace ID Langfuse:** {trace_id}
- **ClickUp Task:** {task_url}
- **Data de publicação alvo:** {YYYY-MM-DD}
- **Horário ótimo do cliente:** {HH:MM} ({TZ})
- **Responsáveis:** @mkt-strategist · @mkt-copy · @mkt-art-director · @mkt-social

## Bloco estratégico (`@mkt-strategist`)

- **Objetivo de negócio:** {1 frase}
- **Objetivo da peça:** {1 frase}
- **Público-alvo:** {segmento + estágio na jornada}
- **Framework aplicado:** {Marca 360° / SB7 / Venda Leve / Venda Bruta — justificar em 1 linha}
- **Ângulo central:** {1 frase}
- **KPI primário:** {ex.: salvamentos, alcance único, comentários qualificados, cliques no link}

## Estrutura de slides

Preencher de 6 a 10 slides. Cada linha = um slide.

| # | Função | Direção visual resumida | Copy do slide | Notas |
|---|---|---|---|---|
| 1 | Capa / hook | {1 linha} | {headline final} | {alta promessa, baixa fricção} |
| 2 | Reforço de hook | {} | {} | {} |
| 3 | Problema (SB7) | {} | {} | {} |
| 4 | Guia | {} | {} | {} |
| 5 | Plano — passo 1 | {} | {} | {} |
| 6 | Plano — passo 2 | {} | {} | {} |
| 7 | Plano — passo 3 | {} | {} | {} |
| 8 | Prova / objeção | {} | {} | {} |
| 9 | CTA | {} | {CTA final único} | {clareza > criatividade} |

## Bloco arte (`@mkt-art-director`)

- **Paleta:** {hex1, hex2, hex3} — função de cada cor.
- **Tipografia:** {família + pesos por hierarquia}.
- **Aspect ratio:** {1:1 ou 4:5}.
- **Estilo visual:** {1 frase}.
- **Prompts IA generativa** (quando aplicável):

```text
{Ferramenta}: Midjourney v6 | SD XL | Imagen | DALL·E 3
Prompt: {prompt completo em inglês}
Parâmetros: --ar 4:5 --style raw --s 250
Negative: {ex.: text, watermark, blur, lowres}
```

- **Referências (moodboard):** {3 a 10 links + atribuição}.

## Bloco social (`@mkt-social`)

- **Caption final** (≤ 2.200 caracteres):

```text
{texto completo}
```

- **Primeiro comentário:** {link/contexto extra, se houver}.
- **Hashtag set** (separado em 3 blocos, total ≤ 30):
  - Marca: {#hashtag1 ...}
  - Nicho: {...}
  - Descoberta: {...}
- **Alt text** (descrição acessível PT-BR ≤ 280 chars): {texto}.
- **Geo-tag / collab tag:** {opcional}.
- **Agendamento:** {YYYY-MM-DD HH:MM TZ — ferramenta}.

## Bloco QA (`@qa-marketing`)

- [ ] Cabeçalho preenchido (cliente, trace, task)
- [ ] Bloco estratégico completo
- [ ] Todos os slides preenchidos (estrutura + copy)
- [ ] Bloco arte com paleta + tipografia + prompts ou direção
- [ ] Bloco social com caption + hashtags + alt text + agendamento
- [ ] Veredito: ✅ / ⚠️ / ❌
- [ ] Observações:

## Bloco gate humano

- **Aprovado por:** {nome}
- **Data/hora:** {YYYY-MM-DD HH:MM}
- **Decisão:** ✅ aprovado / ✏️ aprovado com ajustes / ❌ reprovado
- **Comentários:**
