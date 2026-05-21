# Checklist QA — `qa-ia` (L3)

10 itens binários. Qualquer ❌ devolve.

- [ ] **1.** Agente tem front-matter completo (todos os campos KLL).
- [ ] **2.** Persona, responsabilidades, inputs/outputs e dependências preenchidos.
- [ ] **3.** Bloco "NÃO FAZ" presente e específico (delimita fronteira com outros agentes).
- [ ] **4.** Skill / System Prompt segue padrão de qualidade KLL (150–300 palavras, 2ª pessoa, formato obrigatório).
- [ ] **5.** Comandos slash listados com `*help` e `*handoff` no mínimo.
- [ ] **6.** Eval framework configurado (golden dataset + rúbrica) **antes** do go-live.
- [ ] **7.** Baseline eval passou com taxa de aderência ≥ {threshold definido pelo `@ai-evaluator`}.
- [ ] **8.** Trace Langfuse ativo no ambiente do cliente.
- [ ] **9.** Versionado em git com commit conforme convenção KLL.
- [ ] **10.** Status ClickUp = "Aguardando aprovação humana (cliente + Leonardo)".

**Veredito:** ✅ / ⚠️ / ❌
