---
type: tarefa
nome: "Fase 4 — @kll-master (L0) + adaptação kll-marketing pra L0 + docs operacionais"
status: em_execucao
data_abertura: 2026-05-18
owner: "@humano + sessão IA"
fase: 4
branch: fase4/kll-master-e2e
tags:
  - fase-4
  - kll-master
  - L0
  - e2e
  - operacao
---

# Fase 4 — @kll-master (L0) + adaptação kll-marketing pra L0

## Objetivo

Fechar o loop: humano cria task em qualquer das 8 lists → `@kll-master` (L0) detecta + roteia → `@dir-{area}` (L1) recebe + dispara → `squad-orchestrator` (L2-orch) executa pipeline interno → para em `aguardando aprovacao` (gate humano).

## Escopo (após esclarecimento com humano)

- **Parte A:** `.claude/agents/kll-master.md` — codinome **Nexus** (não "Pax", que colide com `@aiox-po`).
- **Parte B:** Adicionar allow rules em `.claude/settings.local.json`.
- **Parte C:** Adaptar `squad-orchestrator.md` e `dir-marketing.md` no kll-marketing.
  - C.1 sequência: `mkt-strategist → mkt-copy → mkt-analyst → qa-marketing` (mapeado pros refined existentes, não inventar agentes briefer/researcher/copywriter).
- **Parte D:** `Cerebelo/05-Operacao/Como-usar-Esquadrao-KLL.md` — usar estado real (todos com L1/L3/orch generic + L2s refined; mkt como pioneer adaptado pro L0).
- **Parte E:** `docs/setup/teste-end-to-end-fase4.md`.
- **Parte F:** Registries (fato-007, evento timeline, kll-master no agents-registry).
- **Parte G:** Veredito + next steps pro humano.

## Regras invioláveis

- NÃO executar o agente.
- NÃO criar task no ClickUp.
- NÃO fazer merge na main.
- Commits atômicos `[fase4]`.
- Se ambíguo, ABORTAR.

## Decisões registradas

- **Codinome Nexus** escolhido (alternativa a Pax pra evitar colisão com `@aiox-po`).
- **Sequência mkt linear** (3 agentes + qa) substitui a sequência pipeline-routing de 7 agentes da Fase 3 — pivot estratégico do humano pra simplificar o primeiro teste e2e.

## Refs

- `Cerebelo/_Sistema/clickup-schema.md` (8 list IDs + 8 custom field IDs reais)
- `Cerebelo/_Sistema/agents-registry.json` (60 agentes; vira 61 com kll-master)
- `squads/_templates/director-template.md`
- `squads/_templates/orchestrator-template.md`
- `squads/kll-marketing/agents/` (squad pioneer)
