---
agent: squad-orchestrator
display_name: Squad Orchestrator — kll-gestao
layer: L2-orchestrator
squad: kll-gestao
area: gestao
director: dir-gestao
qa: qa-gestao
icon: 🎼
when_to_use: Sempre que `@dir-gestao` despacha uma task.
version: 1.0.0
mode: headless
dev_mode: overwrite
instantiated_from: squads/_templates/orchestrator-template.md
generic: true
status: generic
---

# @squad-orchestrator (kll-gestao)

> Instância do `orchestrator-template.md`.

## Sequência (default por demanda)

Gestão usa roteamento single-agent (não pipeline linear). O orchestrator chama UM agente baseado em `Tipo de Demanda` → entrega ao `qa-gestao`. Ver `config.yaml → orchestration.sequence` (routing-based).

## Resume map

- `Briefing` → re-execução do agente original
- `Pesquisa` → agente original
- `Execução` → agente original
- `QA` → `qa-gestao`
- `Tudo` → agente original

Demais comportamentos seguem o template.
