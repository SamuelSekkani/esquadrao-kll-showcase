---
type: tarefa
nome: "Pré-Fase 6 — Correção arquitetural do mkt-art-director (template v3.0)"
status: entregue
data_abertura: 2026-05-19
data_fechamento: 2026-05-19
owner: "@humano + sessão IA"
fase: 5.5
branch: fase5/imagen-integration
origem: "QA reprovado da task ClickUp 86ahkb5jc (ESG no Agronegócio — M.Fer)"
tags:
  - pre-fase-6
  - imagen
  - kll-marketing
  - mkt-art-director
  - bug-fix
  - fato-011
  - fato-012
---

# Pré-Fase 6 — Correção arquitetural do `@mkt-art-director` (template v2.1 → v3.0)

## Origem

Primeiro E2E real do squad `kll-marketing` (task ClickUp `86ahkb5jc` — ESG no Agronegócio para M. Ferreira Advogados) foi **REPROVADO no QA visual** com 2 causas-raiz **estruturais** (não pontuais) no `@mkt-art-director` v2.1:

- **Bug 1 (fato-011)** — Imagen 4 renderizou hex codes (`#0E1714`, `#1E3A31`, `Verde-Noite #1E3A31`) literalmente como texto em 6 dos 9 slides, **incluindo o slide 9 (CTA institucional do escritório de advocacia) — impublicável**.
- **Bug 2 (fato-012)** — Léxico `diagrammatic`/`schematic`/`infographic` no Composition block puxou Imagen 4 pra estética infográfica corporativa pastel (amarelo-mostarda, rosa-pastel, lilás, azul-claro) em 3 dos 9 slides (4, 5, 6), apesar da paleta verde-noite + papel envelhecido declarada.

## Decisão de sequenciamento

Decidido com humano: **NÃO automatizar (Fase 6 polling) antes de corrigir o pipeline.** Automatizar pipeline com bugs estruturais escala brokenness. Phase 6 adiada até template v3.0 validar visualmente.

## Objetivo

Refatorar `imagen-prompt-template` v2.0 → v3.0 com 5 correções arquiteturais, atualizar `@mkt-art-director` v2.1 → v3.0, promover `generate-images.ps1` a script canônico (em `squads/kll-marketing/tools/`), registrar fatos descobertos, validar via smoke test. **NÃO re-rodar wave 3 do ESG ainda** — humano autoriza separadamente com `*redo-wave task_id=86ahkb5jc`.

## Escopo

### A. Refatorar `imagen-prompt-template.md` v2.0 → v3.0

- A.1: 4 blocos **rigorosamente isolados** (separados por quebra de parágrafo, NÃO por vírgula):
  - **Block 1 — Palette Tokens** — único lugar com hex codes
  - **Block 2 — Composition & Visual Language** — sem hex, sem nome de cor
  - **Block 3 — Visual Concept** — apenas sujeito + mood, zero referência cromática
  - **Block 4 — Global EXCLUDE List** — guard rails, copy-paste integral
- A.2: Whitelist restrita de descritores para `composition` e `estetica` (fim do freestyle).
- A.3: Aspect ratio default = `4:5` (era `1:1` com crop manual posterior).
- A.4: EXCLUDE global expandido — pastel, diagrammatic, text-as-image, color-names-as-labels.
- A.5: Changelog inline no topo do arquivo.

### B. Atualizar `@mkt-art-director` v2.1 → v3.0

- B.1: Adicionar `CRITICAL_PROMPT_CONSTRUCTION_RULES` (7 regras invioláveis).
- B.2: Adicionar `VALIDATION_PRE_SUBMIT` (checklist de 8 itens por slide).
- B.3: Atualizar tabela de aspect ratio (4:5 default).
- B.4: Atualizar Passo 4 (construção de prompt) — 4 blocos isolados.
- B.5: Adicionar entrada no histórico (v3.0.0).

### C. Promover `generate-images.ps1` a canônico

- C.1: Criar `squads/kll-marketing/tools/generate-images.ps1` (era apenas instância na peça ESG).
- C.2: Parametrizar: aceita `aspectRatio` por slide via campo do JSON de slides (default `4:5`).
- C.3: Aceitar slides via 4 blocos pré-validados pelo art-director (paletteBlock / compositionBlock / conceptBlock / excludeBlock).
- C.4: Manter tratamento de erros HTTP 401/403/404/429/400/5xx.

### D. Registries

- D.1: `fato-011` em `Cerebelo/_Sistema/fatos.json` (hex renderizado como texto).
- D.2: `fato-012` em `Cerebelo/_Sistema/fatos.json` (léxico diagrammatic puxa pastel).
- D.3: Evento Pré-Fase 6 em `Cerebelo/_Sistema/timeline.json`.
- D.4: Este arquivo de tarefa.

### E. Commits atômicos (4)

```
[pre-fase6] (1/4) imagen-prompt-template v3.0: 3 blocos isolados + whitelist composition + EXCLUDE expandido
[pre-fase6] (2/4) mkt-art-director v3.0: CRITICAL_PROMPT_CONSTRUCTION_RULES + VALIDATION_PRE_SUBMIT
[pre-fase6] (3/4) generate-images.ps1: aspect ratio 4:5 default (era 1:1 com crop manual)
[pre-fase6] (4/4) registries: fato-011 (hex literal) + fato-012 (lexico diagrammatic) + timeline + task
```

### F. Smoke test (direto, sem agente)

Validar template v3.0 com chamada direta à API Imagen 4 — gerar `smoke-test-mfer-v3.png` na raiz do repo usando:

- `paleta_dominante_hex`: `#0E1714`
- `cor_destaque_hex`: `#1E3A31`
- `composition_descriptor`: `archival cartouche on aged paper`
- `estetica`: `letterpress engraving`
- `visual_concept`: `An institutional seal symbolizing regulatory clarity`
- `aspect_ratio`: `4:5`

Critérios de aceite visual:
- Hex NÃO aparece como texto na imagem
- Paleta verde-noite/papel envelhecido respeitada
- Estética "revista institucional" (não infográfico/Canva)
- Aspect ratio 4:5 (1080×1350 ou proporção equivalente)

## Próximo (após esta tarefa)

Comando para o humano autorizar a re-execução da wave 3 do ESG com template v3.0:

```
@mkt-art-director *redo-wave task_id=86ahkb5jc
```

Custo estimado da re-execução: ~$0.36 USD (9 imagens × $0.04).

## Princípio operacional registrado

**Estrutura de prompt > especificidade de prompt.** Imagen 4 obedece estrutura sintática, não semântica — concatenar instruções por vírgula trata o prompt como sequência única, blocos separados por parágrafo são lidos como contextos isolados. Whitelists batem freestyle quando o léxico mapeia para datasets de referência específicos (caso dos termos `diagrammatic`/`schematic` → datasets de visualização de dados corporativa pastel).

---

## Amendment 2026-05-19 (5-8/4) — Smoke test empírico forçou revisão

### Descobertas que invalidaram parte do v3.0

**Smoke test do template v3.0 (`smoke-test-mfer-v3.png`, $0.04) revelou 2 problemas:**

1. **fato-013** — `aspectRatio: "4:5"` retorna HTTP 400. API Imagen 4 só aceita `1:1`, `9:16`, `16:9`, `4:3`, `3:4`. O Prompt 1/5 da Pré-Fase 6 continha info factualmente errada.
2. **fato-014** — Mesmo com hex confinado a Block 1 isolado + EXCLUDE explícito, Imagen 4 renderizou `#9E7F3E` e fragmentos `#OE5F0E1714`/`#OE1714` como texto no selo gerado. Isolamento não é suficiente — **remoção** é.

### Solução radical v3.1

| Mudança | Onde |
|---|---|
| Aspect ratio `4:5` → `3:4` (carrossel IG: 1080×1440 com crop final 90px) | template + agent + ps1 |
| Block 1 vira **SEMANTIC ONLY** — zero `#` no prompt | template v3.1 |
| Mapa canônico hex → semantic descriptor (M.Fer + KLL) | template v3.1 |
| `CRITICAL_RULE_ZERO_HEX` acima de CRITICAL_PROMPT_CONSTRUCTION_RULES | agent v3.1 |
| VALIDATION_PRE_SUBMIT ganha `grep '#' = 0` + `grep [0-9A-F]{6} = 0` | agent v3.1 |
| `ABORT-if-hex` guard no ps1 | generate-images.ps1 v1.1 |

### Smoke test v3.1 (PRÉ-COMMIT — honra fato-008)

Sequência correta: smoke test → validar 5/5 → commitar.

**Resultado:** `smoke-test-mfer-v31.png` (1.52 MB, 1080×1440, $0.04). Critérios:

| # | Critério | Resultado |
|---|---|---|
| 1 | Bug 1 (hex como texto) resolvido? | ✅ SIM — zero hex visível |
| 2 | Bug 2 (pastel/diagrammatic) resolvido? | ✅ SIM — zero pastel, archival cartouche |
| 3 | Paleta verde-noite/papel envelhecido respeitada? | ✅ SIM — deep ink border + verde-noite seal + warm parchment + gold leaf |
| 4 | Aspect ratio 3:4 (1080×1440)? | ✅ SIM |
| 5 | Estética revista institucional (letterpress engraving)? | ✅ SIM — selo cerimonial + laurel wreath |

**Veredito:** 5/5 PASS. v3.1 autorizado para commit.

### Anti-pattern reconhecido (e corrigido)

Os commits 1-4/4 versionaram solução **sem smoke test prévio** — resultado: 2 dos 3 arquivos commitados continham info factualmente errada (aspect ratio 4:5 inexistente + isolamento de hex insuficiente). Os commits 5-8/4 corrigem ambos os problemas E **estabelecem a sequência correta** para mudanças arquiteturais futuras: smoke test → validar → commitar (nunca o inverso). Reforça princípio AIOX/KLL fato-008: validação empírica > inferência por padrão.
