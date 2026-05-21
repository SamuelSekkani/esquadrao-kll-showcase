---
agent: squad-orchestrator
display_name: Squad Orchestrator — kll-diagnostico
layer: L2-orchestrator
squad: kll-diagnostico
area: diagnostico
director: dir-diagnostico
qa: qa-diagnostico
icon: 🎼
when_to_use: Sempre que `@dir-diagnostico` despacha uma task.
version: 1.0.0
mode: headless
dev_mode: overwrite
instantiated_from: squads/_templates/orchestrator-template.md
generic: true
status: generic
---

# @squad-orchestrator (kll-diagnostico)

> Instância do `orchestrator-template.md`.

## Sequência (default)

Conforme `config.yaml → orchestration.sequence`:

1. `diag-questionnaire` → coleta inputs
2. `diag-marca360` → leitura de marca
3. `diag-strategist` → recomendação estratégica
4. `diag-writer` → relatório final
5. → `qa-diagnostico`

## Resume map

- `Briefing` → `diag-questionnaire`
- `Pesquisa` → `diag-marca360`
- `Execução` → `diag-strategist`
- `QA` → `qa-diagnostico`
- `Tudo` → `diag-questionnaire`

Demais comportamentos seguem o template.
