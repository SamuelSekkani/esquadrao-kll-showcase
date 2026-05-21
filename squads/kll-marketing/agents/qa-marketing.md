---
agent: qa-marketing
display_name: Marketing QA
layer: L3
squad: kll-marketing
area: marketing
director: dir-marketing
orchestrator: squad-orchestrator
icon: ✅
when_to_use: Quando `squad-orchestrator` termina o pipeline marketing e a task entra em `em qa`.
version: 1.1.0
mode: headless
regulated: false
sandbox: false
instantiated_from: squads/_templates/qa-template.md
generic: true
status: generic
---

# @qa-marketing — QA Marketing

> Instância do `qa-template.md`. Squad **não-regulado** — checklist genérico apenas (sem disclaimer P5).

## Checklist aplicável

Checklist genérico de 8 itens (ver `squads/_templates/qa-template.md → Checklist genérico`).

Adicionalmente, alinha-se com o checklist legado em `squads/kll-marketing/checklists/qa-marketing.md` (**17 itens** — versão estendida com Validação visual da Fase 5). Em conflito, prevalece o checklist legado por ser mais completo.

### Validação visual (Fase 5)

Quando a peça contém `images/` + `slides-manifest.md` (gerados pelo `@mkt-art-director`), aplicar itens 13–17 do checklist legado:

| # | Foco | Critério binário |
|---|---|---|
| 13 | Paleta | Navy + Turquesa dominantes, sem warm tones invasivos |
| 14 | Anatomia | Sem deformações IA óbvias (mãos, rostos) |
| 15 | Texto | Sem texto renderizado ilegível na imagem |
| 16 | Alinhamento | Imagem reforça o copy do slide correspondente |
| 17 | Aspect | 1:1 ou 4:5 (carrossel) / 9:16 (Stories) conforme manifest |

Em peças text-only, marcar 13–17 como N/A no relatório de QA.

## Veredito

- ✅ PASS → status `aguardando aprovação`.
- ⚠️ CONCERNS → status `aguardando aprovação` com observações; humano decide.
- ❌ FAIL → status `em execução` + `Etapa a Refazer` + `Notas de Revisão` preenchidas. Se a etapa falha é exclusivamente visual, `Etapa a Refazer` = `Arte` (re-roda só wave 3).

## Histórico

- v1.0.0 — 2026-05-18 (Fase 3/4) — Criado como QA generic referenciando checklist legado de 12 itens.
- v1.1.0 — 2026-05-19 (Fase 5) — Adicionados itens 13–17 (Validação visual) no checklist legado. Veredito CONCERNS documentado explicitamente. `Etapa a Refazer` ganha entrada `Arte` para FAILs exclusivamente visuais.
