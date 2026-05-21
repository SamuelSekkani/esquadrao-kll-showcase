# 🩺 Squad Diagnóstico — `kll-diagnostico`

**Camada:** L2 (Execução)
**Diretor (L1):** `@dir-diagnostico` · **QA (L3):** `@qa-diagnostico`
**Versão:** 1.0.0

Squad de execução do diagnóstico empresarial proprietário da KLL. É o ponto de entrada típico de novos clientes na consultoria — produz o retrato da empresa que orienta todas as áreas seguintes (marketing, gestão, jurídico, contábil, tributário).

## Quando usar

- Cliente novo entrando na KLL — diagnóstico inicial obrigatório.
- Cliente existente pedindo reavaliação periódica (trimestral / semestral / anual).
- Cliente solicitando segunda opinião pontual sobre marca, posicionamento ou estratégia.

## Agentes do squad

| Handle | Codinome | Especialidade | Não faz |
|---|---|---|---|
| `@diag-questionnaire` | Sonda | Aplicação + tabulação do questionário KLL | Não analisa, não escreve relatório |
| `@diag-marca360` | Espelho | Análise pelas 4 camadas do Marca 360° | Não estratégia, não redige relatório final |
| `@diag-strategist` | Norte | Estratégia Venda Leve vs. Venda Bruta | Não analisa marca, não redige |
| `@diag-writer` | Pena | Redação do relatório final no padrão KLL | Não opina, não analisa — consolida |

## Frameworks aplicáveis

- **Marca 360°** (KLL, proprietário) — 4 camadas
- **Venda Leve vs. Venda Bruta** (KLL, proprietário)
- **Questionário Diagnóstico KLL** — `// TODO: importar versão definitiva do vault KLL`

Ver `data/frameworks.md`.

## Fluxo operacional

```
ClickUp task → @kll-master → @dir-diagnostico
  → @mem-context-loader carrega pacote do cliente
  → @diag-questionnaire aplica questionário (entrevista ou auto-aplicado)
  → @diag-marca360 lê questionário pelas 4 camadas
  → @diag-strategist formula recomendação Venda Leve/Bruta
  → @diag-writer consolida em relatório padrão KLL
  → @qa-diagnostico revisa
  → gate humano (consultor KLL e cliente)
  → @comm-drive arquiva + @comm-gmail entrega
```

## Tasks principais

| Task | Encadeamento | SLA |
|---|---|---|
| `aplicar-questionario-diagnostico` | questionnaire → marca360 → qa | 48h |
| `gerar-relatorio-marca360` | marca360 → writer → qa | 48h |
| `formular-estrategia-venda` | strategist → writer → qa | 24h |
| `entregar-diagnostico-completo` | orquestra todos + qa | 5 dias úteis |

## Templates

- `templates/questionario-base.md`
- `templates/framework-marca360.md`
- `templates/estrategia-venda-leve-bruta.md`
- `templates/relatorio-diagnostico-kll.md`

## Checklist

`checklists/qa-diagnostico.md`.
