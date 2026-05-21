---
task: mapear-processo-criar-pop
squad: kll-gestao
owner_agent: gest-process
sla_hours: 48
gate: human_approval_required
---

# Task: Mapear processo e produzir POP

## Objetivo

Mapear um processo existente do cliente (As-Is), redesenhar quando solicitado (To-Be) e produzir POP no padrão KLL.

## Trigger

- Task ClickUp `Tipo = Mapeamento de Processo` + nome do processo.

## Steps

1. `@dir-gestao` carrega contexto e identifica dono do processo no cliente.
2. `@gest-process` agenda entrevista (30–60 min) com quem executa.
3. Executa `*mapear` produzindo BPMN simplificado As-Is em Mermaid.
4. Executa `*automatizavel` marcando passos com `🤖` para o `kll-rpa`.
5. Quando solicitado: `*redesenhar` produzindo To-Be.
6. Executa `*pop` preenchendo `templates/pop-padrao-kll.md`.
7. `*handoff` para `@qa-gestao` (ou para `kll-rpa` se houver passos automatizáveis priorizados).
8. Gate humano.

## Definition of Done

- [ ] Entrevista com executante registrada (transcrição/notas).
- [ ] BPMN As-Is em Mermaid.
- [ ] Gargalos identificados.
- [ ] (Se aplicável) BPMN To-Be em Mermaid.
- [ ] POP completo (contexto, dono, gatilho, passos, critério de feito, exceções).
- [ ] Passos automatizáveis marcados.
- [ ] Checklist `qa-gestao` ✅.
