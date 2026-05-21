---
agent: squad-orchestrator
display_name: Squad Orchestrator — kll-tributario
layer: L2-orchestrator
squad: kll-tributario
area: tributario
director: dir-tributario
qa: qa-tributario
icon: 🎼
when_to_use: Sempre que `@dir-tributario` despacha uma task.
version: 1.0.0
mode: headless
dev_mode: overwrite
regulated: true
sandbox: true
instantiated_from: squads/_templates/orchestrator-template.md
generic: true
status: generic
---

# @squad-orchestrator (kll-tributario)

> Instância do `orchestrator-template.md`. Squad **regulado** + **sandbox**.

## Sequência (default por demanda)

Routing-based. Saída obrigatória por `qa-tributario` com R1-R4 (regulado) + S1-S3 (sandbox).

## Resume map

- `Briefing` → agente original
- `Pesquisa` → agente original
- `Execução` → agente original
- `QA` → `qa-tributario`
- `Tudo` → agente original

## Overrides

- **Regulado:** pipeline NÃO libera sem R1-R4.
- **Sandbox:** todo output precisa ter aviso "CÁLCULO EM SANDBOX" no topo. Faltou → devolução automática.
- Disclaimer ausente em qualquer L2 = devolução automática antes do QA.

Demais comportamentos seguem o template.
