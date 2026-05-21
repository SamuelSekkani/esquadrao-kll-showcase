---
task: arquitetar-agente-cliente
squad: kll-ia
owner_agent: ai-architect
sla_hours: 120
gate: human_approval_required
---

# Task: Arquitetar agente para cliente

## Objetivo

Desenhar arquitetura completa de um agente novo para um cliente da KLL, seguindo metodologia AIOX + padrões KLL.

## Trigger

- Task ClickUp `Tipo = Novo Agente Cliente`.

## Steps

1. `@dir-ia` carrega contexto + brief do cliente.
2. `@ai-architect` executa `*requisitos` em conjunto com cliente (workshop ou async).
3. Executa `*arquitetar` produzindo `templates/arquitetura-agente.md`.
4. Executa `*diagrama` (Mermaid).
5. `*handoff` para `@ai-prompt` redigir skill/system prompt.
6. `@ai-prompt` executa `*redigir`.
7. Quando RAG aplicável: `@ai-trainer` monta dataset.
8. `@ai-evaluator` monta golden dataset + rúbrica + baseline.
9. `*handoff` para `@qa-ia`.
10. Sandbox 7 dias no cliente.
11. Go-live com observabilidade Langfuse.

## Definition of Done

- [ ] Arquitetura completa em `templates/arquitetura-agente.md`.
- [ ] Front-matter, persona, NÃO FAZ, comandos, dependências.
- [ ] Diagrama Mermaid.
- [ ] Skill/system prompt redigido por `@ai-prompt`.
- [ ] RAG (se aplicável) montado.
- [ ] Eval framework com baseline ≥ threshold.
- [ ] Versionado em git.
- [ ] Langfuse ativo.
- [ ] Checklist `qa-ia` ✅.
- [ ] Cliente + Leonardo aprovaram.
