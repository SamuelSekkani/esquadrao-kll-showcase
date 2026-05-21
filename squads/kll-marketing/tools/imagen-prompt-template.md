---
type: prompt-template
tool: imagen-prompt-template
versao: 3.1.0
consumido_por:
  - mkt-art-director
brand: dinâmico (lido de clientes/{slug}/00-Contexto/CLIENTE.md em runtime; hex permanece em CLIENTE.md como referência humana, mas é traduzido para semantic descriptors antes de submeter)
idioma_output: en-US
data: 2026-05-19
fase: 5
status: spec-ativa
---

# imagen-prompt-template — Universal Prompt Template (Brand-Aware, Zero-Hex Prompt)

> Template canônico que o `@mkt-art-director` usa pra construir cada prompt **Imagen 4** respeitando os brand standards do **cliente declarado na task**. **Output sempre em inglês** (Imagen 4 tem qualidade significativamente melhor em EN do que PT-BR).

## v3.1.0 — Changelog crítico (Pré-Fase 6 amendment)

> 🔧 **v3.1.0 — 2026-05-19: Remoção radical de hex codes do prompt + correção factual de aspect ratio.**
>
> **Origem:** smoke test do v3.0 (`smoke-test-mfer-v3.png`, $0.04) revelou empiricamente que (a) isolamento em 4 blocos com hex em Block 1 ainda permite Imagen 4 renderizar hex como texto (`#9E7F3E`, fragmentos `#OE5F0E1714` apareceram no selo gerado); (b) aspectRatio `4:5` retorna HTTP 400 — Imagen 4 só aceita `1:1, 9:16, 16:9, 4:3, 3:4`.
>
> **Mudanças:**
> 1. **Block 1 vira semantic-only** — proibido `#RRGGBB`, proibido códigos alfanuméricos do tipo `XXNNNN`. Apenas descritores naturais (`deep ink, dark green-black, near-black with cool undertone`).
> 2. **Aspect ratio default `3:4`** (era `4:5` no v3.0 — valor inexistente na API). Output Imagen 4 em `3:4` = 1080×1440; crop manual final pra 1080×1350 (carrossel IG) = 90px = praticamente zero.
> 3. **Hex permanece em `CLIENTE.md`** como brand reference humana. O `@mkt-art-director` faz a **tradução hex → semantic descriptor em runtime**, antes de submeter.
> 4. **VALIDATION_PRE_SUBMIT** ganha guard rail crítico: `grep '#' no prompt completo retorna zero matches`.

## Princípio arquitetural (registrado em fato-014)

> **A presença de hex codes em qualquer parte do prompt — mesmo declarativa, mesmo isolada em bloco próprio — basta para Imagen 4 renderizar como texto na imagem.** Solução não é isolar; é **remover**. Hex é dado brand humano (CLIENTE.md) — não é input de modelo generativo.

## Histórico

| Versão | Data | Mudanças |
|---|---|---|
| 1.0.0 | 2026-05-19 | Brand KLL hardcoded. Imagen 3. |
| 2.0.0 | 2026-05-19 | Brand dinâmica via CLIENTE.md. Imagen 4. 6 blocos concatenados. |
| 3.0.0 | 2026-05-19 | 4 blocos isolados + whitelist + aspect 4:5 default + EXCLUDE expandido. **(Aspect 4:5 era inválido — corrigido em v3.1.)** |
| **3.1.0** | 2026-05-19 | **Zero-hex prompt + aspect 3:4 (correção factual).** Smoke test v3.0 expôs bug residual (fato-014) e API inexistente (fato-013). |

---

## Anatomia do prompt v3.1

4 blocos rigorosamente isolados, em ordem fixa, separados por quebra de parágrafo (não vírgula).

```text
[BLOCK 1: COLOR TOKENS — semantic only, NO hex]
[BLOCK 2: COMPOSITION & VISUAL LANGUAGE]
[BLOCK 3: VISUAL CONCEPT — subject + mood only]
[BLOCK 4: GLOBAL EXCLUDE LIST]
```

---

### BLOCK 1 — COLOR TOKENS (semantic description, NO hex codes)

```text
Background: {{paleta_dominante_descriptor}}
Foreground accent: {{cor_destaque_descriptor}}
Paper base: {{paleta_paper_descriptor}}
Ceremonial accent: {{cor_cerimonial_descriptor}}
Allowed secondary: {{tokens_secundarios_descriptor}}
NEVER USE: pure white, pure black, pastel tones, cream beyond declared parchment, warm orange, mustard yellow, lilac, sky blue, bright reds
```

**Regra absoluta (fato-014):** zero `#RRGGBB`, zero códigos `XXNNNN`, zero qualquer string interpretável como código de cor. Apenas linguagem natural descritiva.

---

### BLOCK 2 — COMPOSITION & VISUAL LANGUAGE

```text
{{composition_descriptor}}
Aspect ratio: {{aspect_ratio}}
Editorial register: {{estetica}}
Typography reference (do NOT render text): serif body, sans-serif caps for metadata
Layout: centered, generous margins, restrained hierarchy
```

---

### BLOCK 3 — VISUAL CONCEPT (subject + mood only)

```text
{{visual_concept_natural_language}}
Subject focus: {{subject_focus}}
Mood: {{mood_descriptor}}
```

**Regra:** APENAS sujeito + mood. Zero referência cromática (nem hex, nem nome de cor, nem descritor de cor). Sujeito é objeto-no-mundo (`an institutional seal`), não elemento gráfico colorido (`a green seal`).

---

### BLOCK 4 — GLOBAL EXCLUDE LIST (copy-paste integral)

```text
EXCLUDE STRICTLY:
- Hexadecimal codes rendered as text or numbers visible in the image
- Color names written as text labels (e.g. "Verde-Noite", "Deep Ink")
- Any text, watermarks, signatures, brand logos
- Pastel tones (cream beyond declared parchment, light pink, mint, lilac)
- Warm orange, mustard yellow, bright reds, sky blue
- Diagrammatic / schematic / infographic / chart style aesthetic
- Stock photo realism, people, faces, hands
- Any color outside the declared semantic tokens in Block 1
```

---

## Mapa canônico — tradução hex → semantic descriptor (lido em runtime)

O `@mkt-art-director` mantém este mapa pra traduzir cada hex do `CLIENTE.md` em descritor natural language.

### M.Fer (boutique law firm — exemplo de referência)

| Hex em CLIENTE.md | Semantic descriptor (usado no prompt) |
|---|---|
| `#0E1714` | `deep ink, dark green-black, near-black with cool undertone` |
| `#1E3A31` | `verde-noite, muted dark forest green, restrained` |
| `#F2EEE4` | `warm parchment beige, aged document texture, never pure white` |
| `#B8AE99` | `stone gray-beige, matte, never warm` |
| `#6E6B62` | `muted graphite gray, subdued metadata tone` |
| `#DCD5C5` | `pale parchment line, faded archival rule` |
| `#9E7F3E` | `gold leaf, vintage gilt, restrained ceremonial accent` |

### KLL (consultoria — exemplo de referência)

| Hex em CLIENTE.md | Semantic descriptor (usado no prompt) |
|---|---|
| `#052B68` | `deep navy blue, saturated cool blue, premium institutional` |
| `#00F9C9` | `bright turquoise, saturated accent, vivid focal point` |
| `#FBFAF7` | `warm off-white, near-paper, never pure white` |

**Regra de fallback:** se o cliente declara hex sem descriptor mapeado, o agente gera descriptor mínimo via heurística HSL (matiz + saturação + luminosidade em prosa). Nunca submete hex bruto.

---

## Variáveis de substituição (runtime)

### Variáveis de paleta — DESCRIPTORS (não hex)

| Placeholder | Origem | Exemplo M.Fer |
|---|---|---|
| `{{paleta_dominante_descriptor}}` | `CLIENTE.md → brand.paleta_dominante` traduzido | `deep ink, dark green-black, near-black with cool undertone` |
| `{{cor_destaque_descriptor}}` | `CLIENTE.md → brand.cor_destaque` traduzido | `verde-noite, muted dark forest green, restrained` |
| `{{paleta_paper_descriptor}}` | `CLIENTE.md → brand.cor_neutra` traduzido | `warm parchment beige, aged document texture, never pure white` |
| `{{cor_cerimonial_descriptor}}` | `CLIENTE.md → brand.cor_cerimonial` traduzido (se houver) | `gold leaf, vintage gilt, restrained ceremonial accent` |
| `{{tokens_secundarios_descriptor}}` | `CLIENTE.md → brand.tokens_secundarios` traduzidos | `stone gray-beige (matte), muted graphite (metadata), pale parchment line (divider)` |

### `{{composition_descriptor}}` — WHITELIST RESTRITA

✅ **Permitidos (e somente esses):**
- `editorial magazine layout`
- `archival cartouche on aged paper`
- `institutional seal composition`
- `centered emblematic mark`
- `restrained editorial print`
- `official document plate`

❌ **PROIBIDOS (fato-012 — nunca em nenhum bloco):**
- `diagrammatic` / `diagrammatic feel`
- `schematic` / `engineering schematic`
- `infographic` / `infographic style`
- `chart` / `graph` / `chart shapes`
- `structured geometric` / `abstract geometric representation`
- `abstract data viz` / `dashboard`

### `{{aspect_ratio}}` — fato-013 corrigido

| Tipo de peça | Aspect ratio Imagen 4 | Output | Crop final |
|---|---|---|---|
| **Carrossel Instagram** | **`3:4`** (default) | 1080×1440 | manual 1080×1350 (–90px = praticamente zero) |
| Stories / Reels capa | `9:16` | 1080×1920 | – |
| Banner blog / web | `16:9` | 1920×1080 | – |
| Imagem ilustrativa vertical alta | `3:4` | 1080×1440 | – |
| Avatar / quadrado puro | `1:1` | 1024×1024 | – |
| Horizontal moderado | `4:3` | 1440×1080 | – |

> **Aspect ratios suportados pela API Imagen 4 (validado empiricamente em 2026-05-19, fato-013):** `1:1`, `9:16`, `16:9`, `4:3`, `3:4`. **NUNCA tentar `4:5`** — retorna HTTP 400.

### `{{estetica}}` — WHITELIST

✅ **Permitidos:**
- `letterpress engraving`
- `archival lithography`
- `vintage editorial print`
- `restrained institutional`

### `{{visual_concept_natural_language}}` — regra de construção

- 1–2 frases curtas em inglês.
- APENAS sujeito + mood. **Zero referência cromática** (sem hex, sem nome de cor, sem descritor cromático).
- Sujeito é objeto-no-mundo: `an institutional seal commemorating ESG agribusiness rule of 2026`.
- Léxico do cliente (lido de `CLIENTE.md → Léxico ativo`) entra aqui como vocabulário-fonte — mas apenas a parte semântica (`archival cartouche`, `engraved monolith`), nunca a parte cromática.

### `{{subject_focus}}` e `{{mood_descriptor}}`

- `{{subject_focus}}`: foco único do slide (`the central seal`, `the engraved monolith`, `the cartouche border`).
- `{{mood_descriptor}}`: vocabulário restrito — `sober` / `restrained` / `archival` / `contemplative` / `ceremonial` / `dignified`.

---

## Template final montado (cole-e-substitua)

```text
[BLOCK 1: COLOR TOKENS — semantic only, NO hex]
Background: {{paleta_dominante_descriptor}}
Foreground accent: {{cor_destaque_descriptor}}
Paper base: {{paleta_paper_descriptor}}
Ceremonial accent: {{cor_cerimonial_descriptor}}
Allowed secondary: {{tokens_secundarios_descriptor}}
NEVER USE: pure white, pure black, pastel tones, cream beyond declared parchment, warm orange, mustard yellow, lilac, sky blue, bright reds

[BLOCK 2: COMPOSITION & VISUAL LANGUAGE]
{{composition_descriptor}}
Aspect ratio: {{aspect_ratio}}
Editorial register: {{estetica}}
Typography reference (do NOT render text): serif body, sans-serif caps for metadata
Layout: centered, generous margins, restrained hierarchy

[BLOCK 3: VISUAL CONCEPT — subject + mood only]
{{visual_concept_natural_language}}
Subject focus: {{subject_focus}}
Mood: {{mood_descriptor}}

[BLOCK 4: GLOBAL EXCLUDE LIST]
EXCLUDE STRICTLY:
- Hexadecimal codes rendered as text or numbers visible in the image
- Color names written as text labels (e.g. "Verde-Noite", "Deep Ink")
- Any text, watermarks, signatures, brand logos
- Pastel tones (cream beyond declared parchment, light pink, mint, lilac)
- Warm orange, mustard yellow, bright reds, sky blue
- Diagrammatic / schematic / infographic / chart style aesthetic
- Stock photo realism, people, faces, hands
- Any color outside the declared semantic tokens in Block 1
{{client_specific_excludes}}
```

---

## Exemplo de instanciação — M.Fer (slide CTA institucional ESG)

```text
[BLOCK 1: COLOR TOKENS — semantic only, NO hex]
Background: deep ink, dark green-black, near-black with cool undertone
Foreground accent: verde-noite, muted dark forest green, restrained
Paper base: warm parchment beige, aged document texture, never pure white
Ceremonial accent: gold leaf, vintage gilt, restrained
Allowed secondary: stone gray-beige (matte), muted graphite (metadata), pale parchment line (divider)
NEVER USE: pure white, pure black, pastel tones, cream beyond declared parchment, warm orange, mustard yellow, lilac, sky blue, bright reds

[BLOCK 2: COMPOSITION & VISUAL LANGUAGE]
institutional seal composition
Aspect ratio: 3:4
Editorial register: letterpress engraving
Typography reference (do NOT render text): serif body, sans-serif caps for metadata
Layout: centered, generous margins, restrained hierarchy

[BLOCK 3: VISUAL CONCEPT — subject + mood only]
An institutional seal commemorating a regulatory framework, a single emblematic mark at the visual center with generous negative space framing it
Subject focus: the central seal
Mood: ceremonial

[BLOCK 4: GLOBAL EXCLUDE LIST]
EXCLUDE STRICTLY:
- Hexadecimal codes rendered as text or numbers visible in the image
- Color names written as text labels (e.g. "Verde-Noite", "Deep Ink")
- Any text, watermarks, signatures, brand logos
- Pastel tones (cream beyond declared parchment, light pink, mint, lilac)
- Warm orange, mustard yellow, bright reds, sky blue
- Diagrammatic / schematic / infographic / chart style aesthetic
- Stock photo realism, people, faces, hands
- Any color outside the declared semantic tokens in Block 1
Client-specific EXCLUDE: no depiction of success metrics, no comparative imagery, no luxury ostentation, no imperative marketing rhetoric
```

---

## Fallback — cliente sem brand declarado

Se o agente tentar carregar `clientes/{slug}/00-Contexto/CLIENTE.md` e:

- **Diretório não existe** → ABORTAR: `"Cliente não-onboarded. Crie clientes/{slug}/00-Contexto/CLIENTE.md antes de rodar squad."`
- **Arquivo sem `## Identidade visual`** → ABORTAR: `"CLIENTE.md sem seção de brand. Cliente precisa de paleta/tipografia declaradas."`
- **Paleta sem HEX em CLIENTE.md** → ABORTAR: `"Brand do cliente sem HEX explícito em CLIENTE.md. HEX é referência humana — adicionar antes de rodar squad."`
- **Hex sem descritor semântico mapeado** → o agente gera descritor mínimo via heurística HSL (matiz + saturação + luminosidade em prosa). Logar warning + recomendar adicionar entrada ao mapa em template v3.1.

**NUNCA usar valores hardcoded de outro cliente como fallback.** Cross-tenant brand leak é violação P4 / R-001.

---

## Guardrails de prompt (invioláveis)

O art-director NUNCA pode:

- ❌ Incluir caractere `#` no prompt final (fato-014 — Imagen renderiza como texto).
- ❌ Incluir sequência alfanumérica do tipo `XXNNNN` no prompt (fato-014).
- ❌ Usar léxico proibido (`diagrammatic`, `schematic`, `infographic`, `chart`, `graph`, `structured geometric`, `dashboard`) (fato-012).
- ❌ Mencionar cor ou nome de cor em Block 3 (Visual Concept) (fato-011 + fato-014).
- ❌ Tentar `aspectRatio = "4:5"` na API (fato-013 — retorna HTTP 400).
- ❌ Citar nome de artista vivo — risco autoral.
- ❌ Pedir texto renderizado dentro da imagem.
- ❌ Pedir rosto identificável.
- ❌ Usar palavras-gatilho de marketing (`viral`, `hack`, `secret formula`, `miraculous`).
- ❌ Ultrapassar 480 tokens no prompt — truncamento silencioso.
- ❌ Usar paleta/léxico de um cliente em peça de outro — P4 / R-001.
- ❌ Para clientes do regime OAB 205/2021: pedir promessa de resultado, comparação, oferta, desconto, imperativo de venda direta. Adicionar como `Client-specific EXCLUDE:` em Block 4.
