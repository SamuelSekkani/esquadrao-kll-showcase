# Checklist QA — `qa-diagnostico` (L3)

Aplicado pelo `@qa-diagnostico` antes de qualquer entrega seguir para o gate humano (consultor KLL + cliente).

10 itens binários.

- [ ] **1.** Questionário aplicado e tabulado em `templates/questionario-base.md`, sem campos vazios sem justificativa.
- [ ] **2.** Marca 360° preenchido nas 4 camadas em `templates/framework-marca360.md`. Nenhuma camada vazia.
- [ ] **3.** Conexões entre camadas explicitadas (não isolamento por camada).
- [ ] **4.** Estratégia Venda Leve vs. Venda Bruta proposta em `templates/estrategia-venda-leve-bruta.md` com justificativa amarrada às camadas.
- [ ] **5.** Relatório final consolidado em `templates/relatorio-diagnostico-kll.md`, no padrão KLL.
- [ ] **6.** Sem dados, frases, nomes ou exemplos de outro cliente.
- [ ] **7.** Toda afirmação de "estado atual" está amarrada a uma resposta do questionário (com referência ao bloco).
- [ ] **8.** Recomendações estão classificadas (Curto / Médio / Longo prazo).
- [ ] **9.** Trace Langfuse registrado no ClickUp.
- [ ] **10.** Status ClickUp = "Aguardando aprovação humana" com link para o relatório e checklist em comentário.

---

**Veredito QA:**

- ✅ APROVADO
- ⚠️ CONCERNS (com nota)
- ❌ REPROVADO (devolve ao agente responsável)
