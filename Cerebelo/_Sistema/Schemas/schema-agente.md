---
type: schema
schema_id: agente
versao: "1.0.0"
aplica_em:
  - "[[02-Squads]]/*/Agentes/*"
mantido_por: "[[02-Squads/kll-ia/Agentes/ai-architect]]"
tags:
  - schema
  - sistema
  - agente
---

# Schema B — Agente

> [!info] Contexto
> Toda nota em `02-Squads/{squad}/Agentes/{handle}.md` **deve** começar com este front-matter. Alimenta o Base [[00-Dashboard/Agentes]] e o canvas [[06-Canvas/Mapa-Agentes]].

## Properties

```yaml
---
type: agente
handle: "@mkt-copy"
display_name: "Copy Strategist"
codename: "Letra"
layer: L2
squad: "[[02-Squads/kll-marketing/README]]"
director: "[[02-Squads/kll-marketing/Agentes/dir-marketing]]"
qa: "[[02-Squads/kll-marketing/Agentes/qa-marketing]]"
status: ativo
versao: "1.0.0"
modelo_llm: "claude-sonnet-4-7"
ultima_execucao:
tasks_executadas: 0
taxa_aprovacao: 0
tags:
  - agente
  - {squad-curto}
---
```

## Enums permitidos

| Property | Valores |
|---|---|
| `layer` | `L0`, `L1`, `L2`, `L3`, `L4`, `L5` |
| `status` | `ativo`, `em-desenvolvimento`, `depreciado` |
| `modelo_llm` | `claude-sonnet-4-7`, `claude-opus-4-7`, `claude-haiku-4-5-20251001`, `gpt-4o`, `gemini-2.0-flash` |

## Camadas (layer)

- **L0** — Master / orchestrator (`@kll-master`)
- **L1** — Diretores de squad (`@dir-*`)
- **L2** — Execução especialista
- **L3** — QA (`@qa-*`)
- **L4** — Memória / contexto (`@mem-context-loader`)
- **L5** — Comunicação / saída (`@comm-drive`, `@comm-gmail`, `@comm-telegram`)

## Regras

> [!warning] Handle imutável
> Uma vez publicado, `handle` (ex.: `@mkt-copy`) não muda. Renomear quebra logs, traces e backlinks históricos.

> [!info] Codename
> Codinome humano (ex.: "Letra", "Olho", "Lupa") — usado em UI para Leonardo. Opcional, mas recomendado.

## Backlinks

- [[00-Dashboard/Agentes]]
- [[06-Canvas/Mapa-Agentes]]
- [[_Sistema/Templates-Notas/template-agente]]
