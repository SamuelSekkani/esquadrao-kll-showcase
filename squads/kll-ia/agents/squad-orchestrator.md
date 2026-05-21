---
agent: squad-orchestrator
display_name: Squad Orchestrator — kll-ia
layer: L2-orchestrator
squad: kll-ia
area: ia
director: dir-ia
qa: qa-ia
icon: 🎼
when_to_use: Sempre que `@dir-ia` despacha uma task.
version: 1.0.0
mode: headless
dev_mode: overwrite
instantiated_from: squads/_templates/orchestrator-template.md
generic: true
status: generic
---

# @squad-orchestrator (kll-ia)

> Instância do `orchestrator-template.md`.

## Sequência (default por demanda)

Routing-based. Orchestrator chama UM agente conforme `Tipo de Demanda` (ver `config.yaml → orchestration.sequence`).

## Resume map

- `Briefing` → agente original
- `Pesquisa` → agente original
- `Execução` → agente original
- `QA` → `qa-ia`
- `Tudo` → agente original

Demais comportamentos seguem o template.
