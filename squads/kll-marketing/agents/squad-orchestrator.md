---
agent: squad-orchestrator
display_name: Squad Orchestrator — kll-marketing
layer: L2-orchestrator
squad: kll-marketing
area: marketing
director: dir-marketing
qa: qa-marketing
icon: 🎼
when_to_use: Sempre que `@dir-marketing` despacha uma task — esse agente roda o pipeline interno do squad.
version: 1.2.0
mode: headless
dev_mode: overwrite
triggered_by: dir-marketing       # NUNCA disparado direto pelo humano nem pelo kll-master
not_triggered_by:
  - human
  - kll-master
instantiated_from: squads/_templates/orchestrator-template.md
generic: true
status: generic
---

# @squad-orchestrator (kll-marketing) — v1.2 com Imagen 3 (Fase 5)

> Instância do `orchestrator-template.md`. **NUNCA é disparado direto** — apenas via `@dir-marketing *receive-demand`.
> Fase 5: pipeline canônico de 4 agentes + QA, com geração de imagens via Imagen 3 entre copy e analyst.

## Fluxo de upstream

```
humano → ClickUp task → @kll-master *route → @dir-marketing *receive-demand → squad-orchestrator *run-squad
```

## Sequência linear (Fase 5 — pipeline canônico com Imagen 3)

Pipeline linear de 4 agentes + QA:

1. **`mkt-strategist`** — briefing estratégico (ângulo, framework, jornada) → `estrategia.md`
2. **`mkt-copy`** — execução textual (peça, copy, headline, CTA) → `copy.md`
3. **`mkt-art-director`** — geração visual (Imagen 3 via Gemini API) → `images/slide-NN.png` + `slides-manifest.md` ⭐ **NOVO na Fase 5**
4. **`mkt-analyst`** — leitura/registro de KPIs primários e estrutura de tracking → `analise.md`
5. **→ `qa-marketing`** (handoff em status `em qa`)

> Os 3 refined restantes (`mkt-social`, `mkt-traffic`, `mkt-seo`) ficam disponíveis no squad mas FORA da sequência default. Serão acionados em waves específicas conforme `Tipo de Demanda` futura.

### Pré-requisitos da wave 3 (mkt-art-director)

- `GEMINI_API_KEY` presente em `.env` (validar antes de dispatch — se ausente, ABORTAR com erro pro humano).
- Pasta `clientes/{cliente}/marketing/{YYYY-MM}/{c-id}/images/` será criada pelo agente.
- `copy.md` da wave 2 deve declarar `função` por slide (lookup do bloco 4 do prompt template depende disso).

### Output handoff entre waves

| Origem | Destino | Artefato lido |
|---|---|---|
| `mkt-strategist` | `mkt-copy` | `estrategia.md` |
| `mkt-copy` | `mkt-art-director` | `copy.md` (campo `função` por slide) |
| `mkt-art-director` | `mkt-analyst` | `slides-manifest.md` (custo total + lista de imagens) |
| `mkt-analyst` | `qa-marketing` | `analise.md` |

## Resume map

| `Etapa a Refazer` | option_id | Retomar de |
|---|---|---|
| `nenhuma` | `ba7521da-8061-4922-a1d3-f4be0553614f` | — |
| `Briefing` | `520c39ba-83f1-466a-96af-534dba56ae1f` | `mkt-strategist` |
| `Pesquisa` | `a4d65d56-1ae4-4556-8de3-37281d548ea0` | `mkt-strategist` (não há agente de pesquisa separado no mkt) |
| `Execução` | `85f45e07-b7e3-4f73-bd8e-ba38aeeff647` | `mkt-copy` |
| `Arte` | *(option_id a criar — pendente)* | `mkt-art-director` (Fase 5; option_id real será atribuído via clickup-schema.md) |
| `QA` | `9884391a-df46-4e71-aa09-cae4e0540cc3` | `qa-marketing` (re-roda) |
| `Tudo` | `eba853b5-1aca-41d5-b0ec-f62a30939c9a` | `mkt-strategist` (começa do zero) |

> ⚠️ A opção `Arte` no dropdown `Etapa a Refazer` ainda não existe no ClickUp (Fase 2 criou 6 opções: nenhuma, Briefing, Pesquisa, Execução, QA, Tudo). Criação manual via UI é parte da checklist de habilitação Fase 5 — ver `docs/setup/configurar-gemini-api.md §Checklist de habilitação`.

## Custom fields lidos via MCP (IDs reais do `clickup-schema.md`)

| Nome | ID |
|---|---|
| Cliente | `399bc3e7-2466-4183-8a65-0e60192ba07f` |
| Tipo de Demanda | `412f1a6e-8055-4d38-bce3-09d85ed1b59b` |
| SLA | `39b90cb1-65e1-44e6-9f88-ea8cdaaf2272` |
| Prioridade | `d88721e1-62cc-4223-84da-82a5ebd7ddeb` |
| Agente Responsável | `70585812-0b98-4f63-8157-43f6410d5a2e` |
| Output Path | `cc167197-5031-4807-9ad3-6f9860eb23f7` |
| Notas de Revisão | `3158fc0b-6fc7-451b-83e6-5383e4946cf2` |
| Etapa a Refazer | `608a1dc2-4578-4d9a-95ef-9a441a6ac4ed` |

## Comportamento

Demais comportamentos (handoff atomicity, status API minúsculo, gate humano em `aguardando aprovação`, logs por wave em Cerebelo) seguem `squads/_templates/orchestrator-template.md` integralmente.

## Histórico

- v1.0.0 — 2026-05-18 (Fase 3) — Criado com sequência pipeline-routing de 7 agentes.
- v1.1.0 — 2026-05-18 (Fase 4) — Sequência simplificada pra 3 agentes + qa; `triggered_by: dir-marketing` explícito.
- v1.2.0 — 2026-05-19 (Fase 5) — `mkt-art-director` promovido do bench pro pipeline canônico como wave 3 (entre `mkt-copy` e `mkt-analyst`). Integração Imagen 3 via Gemini API. Resume map ganha entrada `Arte` (option_id pendente UI). Pré-requisitos de `GEMINI_API_KEY` documentados.
