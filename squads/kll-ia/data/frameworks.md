# Frameworks aplicáveis — `kll-ia`

## 1. AIOX — metodologia do Esquadrão KLL

Estrutura de orquestração de agentes da KLL. Princípios:

1. **CLI First** — todo agente é executável por linha de comando (`*comando`) antes de ter UI.
2. **Observability** — toda execução tem trace Langfuse com input/output, latência, custo.
3. **UI** — chega depois, em cima de uma operação que já funciona via CLI.

Princípios fundadores (aplicam a todo agente criado):

- **Especialista único** — cada agente faz UMA coisa.
- **Gate humano obrigatório** — nenhum output segue sem aprovação humana.
- **Contexto isolado** — cada cliente tem ambiente próprio.

## 2. Anatomia de um agente KLL

Todo agente tem:

- **Front-matter YAML** — `agent`, `display_name`, `codename`, `layer`, `squad`, `director`, `qa`, `icon`, `when_to_use`, `version`.
- **Persona** — 3 a 5 frases, identidade, tom.
- **Responsabilidades únicas** — bullets do que faz + 1 bullet "NÃO FAZ".
- **Inputs esperados** — lista.
- **Outputs entregues** — lista com formato e destino.
- **Frameworks aplicáveis** — referências.
- **Comandos slash** — lista com `*nome — descrição`.
- **Guardrails** — bullets.
- **Skill / System Prompt** — 150–300 palavras executáveis pela API Anthropic, em segunda pessoa, com formato de output explícito.
- **Dependências** — Upstream / Downstream / Sidecar.

## 3. Skill / System Prompt — padrão de qualidade

Critérios para um prompt KLL ser considerado pronto:

- ✅ Define identidade em 1–2 frases.
- ✅ Define entrada esperada em 1 frase.
- ✅ Define saída esperada com **formato obrigatório** (lista numerada das seções do output).
- ✅ Define ≥ 3 regras invioláveis.
- ✅ Define comando de handoff.
- ✅ PT-BR (a menos que cliente exija outro idioma).
- ✅ Tamanho: 150–300 palavras.
- ✅ Segunda pessoa ("Você é X. Recebe Y. Produz Z.").

## 4. RAG / Dataset — padrão KLL

- **Embedding:** `text-embedding-3-large` (OpenAI) ou alternativa local quando privacidade exigir.
- **Vector DB:** Qdrant (padrão KLL).
- **Chunking:** 500–1.000 tokens, overlap 100.
- **Metadados:** `cliente_id`, `documento_origem`, `data_ingestao`, `versao`.
- **Reindex:** trigger por atualização de fonte (via `@kll-master`).
- **Curadoria:** mínimo 30 exemplos few-shot positivos + 10 negativos por agente para baseline.

## 5. Eval framework KLL

- **Golden dataset:** 30 a 100 casos curados, com input + output esperado + rúbrica.
- **Rúbrica:** lista de critérios binários (aderência ao formato, base legal citada, sem cross-contamination, etc.) + critério qualitativo (1–5).
- **Modos de eval:** automático (string match, regex, judge LLM) + humano (sample 10–20% para qualitativo).
- **Métricas:** taxa de aderência, taxa de alucinação, latência média, custo médio.
- **Cadência:** baseline antes do go-live + mensal em produção + ad-hoc após mudança de prompt.

## 6. Versionamento

Todo prompt + skill + dataset versionado em git. Commits seguem convenção:
- `feat(prompt): {agente} — {alteração}`
- `fix(rag): {agente} — {correção}`
- `chore(eval): {agente} — {nova rúbrica}`
