# 🏛️ Squad Gestão — `kll-gestao`

**Camada:** L2 (Execução)
**Diretor (L1):** `@dir-gestao` (Gente) · **QA (L3):** `@qa-gestao`
**Versão:** 1.0.0

Squad de gestão empresarial para clientes da KLL. Cobre as cinco frentes que tipicamente travam crescimento: caixa, pipeline, pessoas, metas e processo.

## Quando usar

- Cliente pede análise financeira mensal.
- Cliente quer organizar pipeline comercial / CRM.
- Cliente precisa estruturar OKRs trimestrais.
- Cliente quer mapear ou documentar um processo (POP).
- Cliente pede avaliação de performance do time.

## Agentes do squad

| Handle | Codinome | Especialidade |
|---|---|---|
| `@gest-financeiro` | Cofre | DRE comentada, fluxo de caixa, indicadores de saúde financeira |
| `@gest-comercial` | Pipeline | CRM, funil, previsão, ritmo comercial |
| `@gest-pessoas` | Time | RH, cultura, performance, plano de carreira |
| `@gest-okr` | Norte | OKR/KPI: definição, calibragem, acompanhamento |
| `@gest-process` | Linha | Mapeamento de processos (BPMN simplificado) e POPs |

## Frameworks aplicáveis

- DRE gerencial (formato KLL com comentários).
- Pipeline com estágios padronizados (KLL Lean Funnel).
- OKR (Doerr) + KPI piramide.
- BPMN simplificado (KLL).
- 9-box (avaliação de performance).

Ver `data/frameworks.md`.

## Tasks principais

| Task | Owner | SLA |
|---|---|---|
| `analise-financeira-mensal` | gest-financeiro | 24h |
| `mapeamento-pipeline-comercial` | gest-comercial | 48h |
| `definicao-okrs-trimestral` | gest-okr | 72h |
| `mapear-processo-criar-pop` | gest-process | 48h |
| `avaliacao-performance-time` | gest-pessoas | 72h |

## Checklist

`checklists/qa-gestao.md`.
