---
type: schema
schema_id: aprendizado
versao: "1.0.0"
aplica_em:
  - "[[03-Conhecimento/Aprendizados]]/*"
  - "[[02-Squads]]/*/Aprendizados"
mantido_por: "[[02-Squads/kll-ia/Agentes/ai-architect]]"
tags:
  - schema
  - sistema
  - aprendizado
---

# Schema E — Aprendizado

> [!info] Contexto
> Lesson learned capturada após task. Vai para `03-Conhecimento/Aprendizados/{YYYY-MM-DD}-{slug}.md` (transversal) ou `02-Squads/{squad}/Aprendizados.md` (interno do squad). Alimenta o Base [[00-Dashboard/Aprendizados]].

## Properties

```yaml
---
type: aprendizado
aprendizado_id: "APR-YYYYMMDD-NNNN"
area: marketing
contexto: "[[02-Squads/kll-marketing/Tasks/TSK-YYYYMMDD-NNNN]]"
cliente: "[[01-Clientes/{slug-cliente}/CLIENTE]]"
data: 2026-05-15
impacto: medio
aplicar_em:
  - "[[02-Squads/kll-marketing/Agentes/mkt-copy]]"
  - "[[02-Squads/kll-marketing/Agentes/mkt-strategist]]"
autor: "[[02-Squads/kll-marketing/Agentes/qa-marketing]]"
tags:
  - aprendizado
  - lesson-learned
  - {area}
---
```

## Enums permitidos

| Property | Valores |
|---|---|
| `area` | `marketing`, `diagnostico`, `gestao`, `juridico`, `contabil`, `tributario`, `ia`, `rpa`, `transversal` |
| `impacto` | `baixo`, `medio`, `alto`, `critico` |

## Seções obrigatórias no corpo

```markdown
## Observação
Descrição do padrão observado.

## Causa raiz
Por que isso aconteceu.

## Recomendação
Ação a ser aplicada nos `aplicar_em`.

## Validação
Como saberemos que a recomendação funciona.
```

## Regras

> [!warning] Aprendizado sem `aplicar_em` é inútil
> Se ninguém aplica, é só uma anotação. Liste explicitamente os agentes/templates impactados.

> [!danger] Impacto crítico vai para Riscos
> Se `impacto: critico`, criar entrada espelho em [[05-Operacao/Riscos]] no mesmo dia.

## Backlinks

- [[00-Dashboard/Aprendizados]]
- [[_Sistema/Templates-Notas/template-aprendizado]]
