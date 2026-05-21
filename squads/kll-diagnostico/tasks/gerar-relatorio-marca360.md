---
task: gerar-relatorio-marca360
squad: kll-diagnostico
owner_agent: diag-marca360
sla_hours: 48
gate: human_approval_required
---

# Task: Gerar análise Marca 360°

## Objetivo

Produzir leitura completa da marca do cliente pelas 4 camadas do Marca 360°, com diagnóstico, evidências e conexões.

## Trigger

- `*handoff` recebido de `@diag-questionnaire`.
- Ou task ClickUp `Tipo = Análise Marca 360°` isolada (cliente já tem questionário).

## Steps

1. `@diag-marca360` recebe `templates/questionario-base.md` preenchido.
2. Lê materiais públicos do cliente (site, redes, mídia).
3. Executa `*ler` percorrendo as 4 camadas.
4. Para cada camada: preenche diagnóstico, evidências (com referência ao bloco do questionário), pontos fortes, fragilidades, score 1–5.
5. Executa `*conexoes` documentando como camadas se afetam.
6. Executa `*gaps` listando informações faltantes.
7. Preenche `templates/framework-marca360.md`.
8. `*handoff` para `@diag-strategist`.
9. (Em fluxo completo) segue para `formular-estrategia-venda`.

## Definition of Done

- [ ] 4 camadas preenchidas (nenhuma vazia).
- [ ] Toda afirmação amarrada a evidência citada.
- [ ] Score 1–5 em cada camada.
- [ ] Seção "Conexões entre camadas" presente.
- [ ] Gaps listados.
- [ ] Trace Langfuse no ClickUp.
- [ ] Log no Obsidian.
