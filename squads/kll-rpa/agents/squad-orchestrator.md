---
agent: squad-orchestrator
display_name: Squad Orchestrator — kll-rpa
layer: L2-orchestrator
squad: kll-rpa
area: rpa
director: dir-rpa
qa: qa-rpa
icon: 🎼
when_to_use: Sempre que `@dir-rpa` despacha uma task.
version: 1.0.0
mode: headless
dev_mode: overwrite
instantiated_from: squads/_templates/orchestrator-template.md
generic: true
status: generic
---

# @squad-orchestrator (kll-rpa)

> Instância do `orchestrator-template.md`.

## Sequência (default por demanda)

Routing-based:

- novo workflow → `rpa-developer` → `qa-rpa`
- integração → `rpa-integrator` → `qa-rpa`
- monitoramento → `rpa-monitor` → `qa-rpa`

## Resume map

- `Briefing` → agente original
- `Pesquisa` → agente original
- `Execução` → agente original (re-roda)
- `QA` → `qa-rpa`
- `Tudo` → agente original

Demais comportamentos seguem o template.
