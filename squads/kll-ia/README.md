# 🧠 Squad IA — `kll-ia`

**Camada:** L2 (Execução) · **Foco: produto vendável**
**Diretor (L1):** `@dir-ia` (Cérebro) · **QA (L3):** `@qa-ia`
**Versão:** 1.0.0

Squad que constrói agentes IA para clientes da KLL. Aplica a metodologia AIOX (CLI First → Observability → UI) e padrões internos do `Esquadrão KLL`.

## Quando usar

- Cliente da KLL pediu um agente próprio.
- Necessário refinar prompt de agente existente que está performando mal.
- Necessário montar RAG / dataset para um agente específico.
- Necessário rodar bateria de eval para validar qualidade de agente em produção.

## Agentes do squad

| Handle | Codinome | Especialidade |
|---|---|---|
| `@ai-architect` | Planta | Arquitetura de agente/squad seguindo AIOX |
| `@ai-prompt` | Pena-IA | Engenharia e refino de prompts e skills |
| `@ai-trainer` | Treinador | RAG, dataset, exemplos, fine-tune leve |
| `@ai-evaluator` | Júri | Eval framework, A/B, métricas de qualidade |

## Frameworks aplicáveis

- **AIOX** (CLI First → Observability → UI).
- **Skill/System Prompt padrão KLL** (mesmo formato dos agentes do `Esquadrão KLL`).
- **Eval framework** (golden dataset + rúbrica + métricas).

Ver `data/frameworks.md`.

## Tasks

| Task | Owner | SLA |
|---|---|---|
| `arquitetar-agente-cliente` | ai-architect | 5 dias |
| `refinar-prompt-existente` | ai-prompt | 24h |
| `montar-dataset-rag` | ai-trainer | 5 dias |
| `rodar-eval-agente` | ai-evaluator | 48h |

## Checklist QA

`checklists/qa-ia.md`.
