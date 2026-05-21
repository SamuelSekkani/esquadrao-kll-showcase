---
type: indice
nome: "Sistema (Meta)"
tags:
  - indice
  - sistema
  - meta
---

# ⚙️ _Sistema — Meta

> [!danger] NÃO TOCAR MANUALMENTE
> Esta pasta é a base de metadados que sustenta o Cerebelo. Schemas, templates, comandos. Mudanças aqui afetam **todo** o vault — sempre via PR revisado por [[../02-Squads/kll-ia/Agentes/ai-architect|@ai-architect]].

## Conteúdo

| Pasta/Arquivo | Função |
|---|---|
| [[Schemas/schema-task\|Schemas/schema-task]] | Schema A — Task executada |
| [[Schemas/schema-agente\|Schemas/schema-agente]] | Schema B — Agente |
| [[Schemas/schema-cliente\|Schemas/schema-cliente]] | Schema C — Cliente |
| [[Schemas/schema-log\|Schemas/schema-log]] | Schema D — Log de execução |
| [[Schemas/schema-aprendizado\|Schemas/schema-aprendizado]] | Schema E — Aprendizado |
| [[Templates-Notas/template-task\|Templates-Notas/]] | 5 templates reutilizáveis (1 por schema) |
| [[Comandos-CLI]] | 6 comandos CLI documentados (`cerebelo:*`) |
| [[Indices/README\|Indices/]] | MOC — Maps of Content |
| `_gen-squads.ps1` | Gerador idempotente do espelho de squads (Fase 3 do build) |
| `_gen-canvas.ps1` | Gerador dos 4 canvases (Fase 5 do build) |

## Quando atualizar

| Situação | Ação | Aprovação |
|---|---|---|
| Novo property em todas as notas de um tipo | Atualizar schema + template + Base correspondente | @ai-architect + Leonardo |
| Novo enum value | Atualizar schema | @ai-architect |
| Novo comando CLI | Documentar em [[Comandos-CLI]] + expor como tool do `@kll-master` (MCP ClickUp) | @ai-architect |
| Novo tipo de nota (`type: X`) | Criar schema novo + Base novo | @ai-architect + Leonardo |

## Versionamento

Cada schema tem `versao:` no front-matter. Mudança disruptiva (remoção/renomeação de property) incrementa major. Mudança aditiva incrementa minor.

> [!warning] Migração
> Mudança disruptiva em schema requer **script de migração** das notas existentes antes do merge. Sem migração, Bases quebram.
