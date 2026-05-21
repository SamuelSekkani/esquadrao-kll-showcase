---
type: tarefa
nome: "Fase 5 — Integração Imagen 3 (Gemini API) ao squad kll-marketing"
status: em_execucao
data_abertura: 2026-05-19
owner: "@humano + sessão IA"
fase: 5
branch: fase5/imagen-integration
tags:
  - fase-5
  - imagen
  - gemini
  - kll-marketing
  - mkt-art-director
  - mvp
---

# Fase 5 — Integração Imagen 3 (Gemini API) ao squad kll-marketing

## Objetivo

Integrar geração de imagens estáticas via **Google Imagen 3** (Gemini API) ao pipeline do squad `kll-marketing`, substituindo as referências genéricas a Midjourney/Firefly/Adobe que existiam no `@mkt-art-director` original. Foco MVP: 32 carrosséis da campanha institucional KLL — 60 dias.

## Decisões congeladas (2026-05-18, sessão anterior)

- **Stack de imagens:** Imagen 3 via Google Gemini API (REST). Não Midjourney, não Firefly, não Adobe.
- **Auth:** API key (Google Cloud com billing ativo no projeto do humano).
- **Foco do MVP:** apenas imagens estáticas dos 32 carrosséis. Vídeo/Reels fora do escopo.
- **Posição no fluxo:** `@mkt-art-director` entre `@mkt-copy` e `@mkt-analyst` (era bench → vai pra default).
- **QA visual:** `@qa-marketing` ganha checklist visual (5 itens binários).
- **Idempotência:** se imagem já existe pra mesmo prompt, art-director reusa (cache em disco).

## Escopo

### Parte A — Infraestrutura
- A.1 Adicionar `GEMINI_API_KEY` em `.env.example` (não no `.env` real).
- A.2 Criar `squads/kll-marketing/tools/imagen-client.md` — spec REST do client.
- A.3 Criar `squads/kll-marketing/tools/imagen-prompt-template.md` — template universal de prompt com guardrails KLL.

### Parte B — `@mkt-art-director` (refined v2.0.0)
- Persona: art director sênior KLL, brand KLL fluente.
- Modo headless.
- Recebe `copy.md` + `CLIENTE.md` como input.
- Gera 8–10 prompts (1 por slide) usando o template universal.
- Chama Imagen 3 via tool (`imagen-client.md`).
- Salva imagens em `clientes/{cliente}/marketing/{periodo}/{c-id}/images/`.
- Output: `slides-manifest.md` com mapeamento slide → imagem + prompt usado + hash.
- Cache: se imagem existe e prompt idêntico (hash), reusa.

### Parte C — Squad-orchestrator (v1.2.0) + config + dir
- Nova sequência linear (5 passos + qa):
  1. `mkt-strategist` → `estrategia.md`
  2. `mkt-copy` → `copy.md`
  3. `mkt-art-director` → `images/` + `slides-manifest.md` ⭐ **NOVO**
  4. `mkt-analyst` → `analise.md`
  5. `qa-marketing` → `qa-report.md`
- Mover `mkt-art-director` do `bench` pra `sequence` no `config.yaml`.

### Parte D — `@qa-marketing` (checklist visual)
- Adicionar 5 itens visuais ao checklist legado (12 → 17 itens):
  - Paleta KLL (Navy + Turquesa dominantes).
  - Sem deformações óbvias (mãos, rostos).
  - Sem texto ilegível ou artefatos textuais.
  - Imagem alinhada ao copy do slide.
  - Aspect ratio correto (1:1 ou 4:5 IG).

### Parte E — Documentação
- E.1 `Cerebelo/05-Operacao/Como-usar-Esquadrao-KLL.md` — seção "Geração de imagens via Imagen 3".
- E.2 `docs/setup/configurar-gemini-api.md` — passo-a-passo humano: ativar Vertex AI, gerar API key, colocar no `.env`, custo (~$0.04/imagem, ~$0.40/carrossel).

### Parte F — Registries
- F.1 `fato-009` em `Cerebelo/_Sistema/fatos.json`.
- F.2 Evento Fase 5 em `Cerebelo/_Sistema/timeline.json`.

### Parte G — NÃO TESTAR AINDA
- Apenas implementação de infraestrutura nesta sessão.
- Sem chamada real à API Imagen.
- Commits em batches `[fase5]`.
- Reporte final: lista de arquivos + comando exato pra primeiro teste + custo estimado pra rodar C02 com imagens.

## Regras invioláveis

- NÃO executar o agente.
- NÃO chamar a API Imagen.
- NÃO criar task no ClickUp.
- NÃO fazer merge na main.
- Commits atômicos `[fase5]`.
- Se ambíguo, ABORTAR.

## Refs

- `clientes/grupokll/marketing/2026-05/c01-carrossel-diagnostico/` — output do primeiro E2E Fase 4 (sem imagens, gap consciente registrado em `qa-report.md`).
- `squads/kll-marketing/agents/mkt-art-director.md` v1.0.0 (será reescrito).
- `squads/kll-marketing/config.yaml` (atualizar `orchestration.sequence` e `orchestration.bench`).
- `Cerebelo/_Sistema/fatos.json` (adicionar fato-009).
- `Cerebelo/_Sistema/timeline.json` (adicionar evento Fase 5).
