---
agent: squad-orchestrator
display_name: Squad Orchestrator — kll-contabil
layer: L2-orchestrator
squad: kll-contabil
area: contabil
director: dir-contabil
qa: qa-contabil
icon: 🎼
when_to_use: Sempre que `@dir-contabil` despacha uma task.
version: 1.0.0
mode: headless
dev_mode: overwrite
regulated: true
instantiated_from: squads/_templates/orchestrator-template.md
generic: true
status: generic
---

# @squad-orchestrator (kll-contabil)

> Instância do `orchestrator-template.md`. Squad **regulado**.

## Sequência (default por demanda)

Routing-based. Orchestrator chama UM agente conforme `Tipo de Demanda`. Saída obrigatória por `qa-contabil` com checklist regulado.

## Resume map

- `Briefing` → agente original
- `Pesquisa` → agente original
- `Execução` → agente original
- `QA` → `qa-contabil`
- `Tudo` → agente original

## Override regulado

- Pipeline NÃO entrega para `aguardando aprovação` sem R1-R4 ✅.
- Disclaimer ausente em qualquer L2 = devolução automática antes do QA.

Demais comportamentos seguem o template.
