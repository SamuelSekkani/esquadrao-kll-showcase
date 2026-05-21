---
task: montar-dataset-rag
squad: kll-ia
owner_agent: ai-trainer
sla_hours: 120
gate: human_approval_required
---

# Task: Montar dataset / RAG para agente

## Objetivo

Configurar pipeline RAG (Qdrant) + curar dataset few-shot (≥ 30 positivos + 10 negativos) para um agente novo do cliente.

## Trigger

- Sub-task de `arquitetar-agente-cliente` quando arquitetura indica RAG.
- Task isolada para refazer RAG quando fontes mudam.

## Steps

1. `@dir-ia` carrega fontes brutas do cliente (manuais, documentos, exemplos passados).
2. `@ai-trainer` executa `*ingest` mapeando fontes.
3. Executa `*chunk` (500–1.000 tokens, overlap 100).
4. Aplica embedding (`text-embedding-3-large` ou alternativa local).
5. Cria Qdrant collection isolada por `cliente_id`.
6. Configura `*reindex` via `@kll-master`.
7. Executa `*fewshot` curando 30+ positivos + 10+ negativos.
8. Versiona dataset em git (LFS quando grande).
9. `*handoff` para `@ai-evaluator` (que vai usar para baseline).

## Definition of Done

- [ ] Pipeline ingest documentado e funcional.
- [ ] Qdrant collection isolada por cliente_id.
- [ ] Metadados (`cliente_id`, `documento_origem`, `data_ingestao`, `versao`) em todos os chunks.
- [ ] Dataset few-shot ≥ 30 positivos + 10 negativos.
- [ ] Versionado em git.
- [ ] Reindex configurado.
- [ ] Política de privacidade documentada.
- [ ] Checklist `qa-ia` ✅.
