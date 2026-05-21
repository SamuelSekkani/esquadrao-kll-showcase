---
type: tarefa
nome: "Fase 3 — Templates base + instanciação L1/L2-orchestrator/L3 nos 8 squads"
status: em_execucao
data_abertura: 2026-05-18
owner: "@humano + sessão IA"
fase: 3
tags:
  - fase-3
  - squads
  - templates
  - orquestracao
---

# Fase 3 — Templates base + instanciação

## Objetivo

1. Criar 4 templates reutilizáveis em `squads/_templates/`.
2. Instanciar L1 (diretor), L2-orchestrator e L3 (QA) em **todos os 8 squads**.
3. Atualizar registries e fatos.
4. Modo "genérico funcional" — estrutura sem refinar persona.

## Escopo (após esclarecimento com humano em 2026-05-18)

- **Parte A:** 4 templates em `squads/_templates/` (director, orchestrator, qa, agent-l2).
- **Parte B:** 24 arquivos novos (3 por squad × 8 squads).
- **Parte C: SKIP** — L2s dos 6 squads não-mkt/não-rpa já estão refinados (codenames, frameworks, disclaimers existentes). Aplicar template genérico em cima degradaria. Confirmado com humano: preservar.
- **Parte D:** Atualizar 8 `config.yaml`, criar `Cerebelo/_Sistema/agents-registry.json` novo, atualizar `fatos.json` + `timeline.json`.
- **Parte E:** Validar e reportar.

## Regras invioláveis (do prompt original)

- NÃO executar nenhum agente.
- NÃO criar tasks no ClickUp.
- NÃO tocar em `squads/kll-marketing/agents/mkt-*` (7 agentes refinados).
- NÃO tocar em `squads/kll-rpa/agents/rpa-*` (3 agentes refinados).
- NÃO tocar em `squads/kll-rpa/tools/n8n.yaml`.
- Disclaimer obrigatório nos 3 squads regulados (jurídico, contábil, tributário).
- Tributário: também AVISO SANDBOX.
- Se ambíguo, ABORTAR e perguntar — não inventar.

## Squad → Area mapping

| Squad | area | director | qa | regulated | sandbox |
|---|---|---|---|---|---|
| kll-marketing | marketing | dir-marketing | qa-marketing | false | false |
| kll-diagnostico | diagnostico | dir-diagnostico | qa-diagnostico | false | false |
| kll-gestao | gestao | dir-gestao | qa-gestao | false | false |
| kll-juridico | juridico | dir-juridico | qa-juridico | **true** | false |
| kll-contabil | contabil | dir-contabil | qa-contabil | **true** | false |
| kll-tributario | tributario | dir-tributario | qa-tributario | **true** | **true** |
| kll-ia | ia | dir-ia | qa-ia | false | false |
| kll-rpa | rpa | dir-rpa | qa-rpa | false | false |

## Refs

- `Cerebelo/_Sistema/clickup-schema.md` (IDs reais dos 8 custom fields)
- `squads/kll-marketing/agents/mkt-strategist.md` (estrutura de referência L2)
- `squads/kll-marketing/checklists/qa-marketing.md` (estrutura de referência QA)
