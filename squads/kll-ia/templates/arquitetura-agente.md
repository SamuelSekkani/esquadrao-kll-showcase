# Template — Arquitetura de Agente (AIOX / KLL)

> Preenchido pelo `@ai-architect`. 1 arquivo por agente desenhado.

## Cabeçalho

- **Cliente:** {cliente}
- **Agente alvo (handle):** {ex.: cliente-foo-vendas}
- **Camada:** L1 / L2 / L3 / L4 / L5
- **Squad pai:** {cliente-foo-vendas-squad} (se aplicável)
- **Diretor (L1):** {handle}
- **QA (L3):** {handle}
- **Versão:** 1.0.0
- **Data:** {YYYY-MM-DD}
- **Trace ID Langfuse:** {trace_id}

## 1. Front-matter proposto

```yaml
---
agent: {handle}
display_name: {Display}
codename: {Codinome}
layer: L2
squad: {squad}
director: {handle-L1}
qa: {handle-L3}
icon: {emoji}
when_to_use: {1 linha}
version: 1.0.0
---
```

## 2. Persona

3 a 5 frases — identidade, tom, especialização.

## 3. Responsabilidades únicas

- {bullet 1}
- {bullet 2}
- {bullet 3}
- **NÃO FAZ:** {fronteira clara com outros agentes}

## 4. Inputs esperados

- {input 1}
- {input 2}

## 5. Outputs entregues

- {output 1 + formato + destino}
- Log em `/04-Logs-Agentes/{YYYY-MM-DD}/{handle}-<task-id>.md`

## 6. Frameworks aplicáveis

- {framework 1}

## 7. Comandos slash

- `*help`
- `*{comando-1}` — {descrição}
- `*{comando-2}` — {descrição}
- `*handoff`

## 8. Guardrails

- {bullet}
- Aguardar aprovação humana antes de output final.
- Contexto isolado por cliente.
- Trace Langfuse.

## 9. Skill / System Prompt (esqueleto)

> 150–300 palavras (será preenchido por `@ai-prompt` na próxima etapa).

## 10. Dependências

- **Upstream:** {handle}
- **Downstream:** {handle}
- **Sidecar:** {handle}

## 11. Diagrama de fluxo (Mermaid)

```mermaid
flowchart TD
    A[Trigger] --> B[@{handle}]
    B --> C[Output]
    C --> D[@qa-{area}]
    D --> E[Gate humano]
```

## 12. Plano de implementação

| Etapa | Responsável | SLA |
|---|---|---|
| Redigir skill prompt | @ai-prompt | 24h |
| Montar RAG (se aplicável) | @ai-trainer | 5d |
| Eval framework + baseline | @ai-evaluator | 48h |
| QA + sandbox cliente | @qa-ia | 7d |
| Go-live | @dir-ia | — |

## Bloco QA + gate humano

- [ ] Checklist `qa-ia` aplicado
- **Aprovado por (cliente + Leonardo):** {}
