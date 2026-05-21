---
type: tarefa
id: 2026-05-16-fase1-limpeza-n8n
titulo: "Fase 1 — Limpeza n8n fora do squad kll-rpa"
status: concluida
data_inicio: 2026-05-16
data_conclusao: 2026-05-16
agente: sessão IA (Claude Opus 4.7)
responsavel_humano: Dev KLL
referencia_plano: "[[../../05-Operacao/Refatoracao-n8n-para-kll-master]]"
tags:
  - tarefa
  - refatoracao
  - fase-1
---

# Tarefa — Fase 1 limpeza n8n

> [!info] Escopo
> Zerar menções a n8n **fora** do squad `kll-rpa`, preservando o squad intocado.
> Geradores PowerShell atualizados **primeiro** (senão regeneram menções).

## Plano (do prompt do dev)

| Passo | Descrição | Commit |
|---|---|---|
| 1 | Pré-flight: git init + tag + branch + estrutura | — |
| 2 | Geradores PowerShell (3 arquivos) | `[refac-n8n] (1/5)` |
| 3 | Mover `n8n.yaml` → `squads/kll-rpa/tools/` | `[refac-n8n] (2/5)` |
| 4 | Limpar `.env` + definições AIOX `@dev` | `[refac-n8n] (3/5)` |
| 5 | Refatorar 7 squads + Cerebelo | `[refac-n8n] (4/5)` |
| 6 | Validação final | `[refac-n8n] (5/5)` |

## Regras invioláveis

- `squads/kll-rpa/**` **NÃO É TOCADO**.
- Cada passo (2-6) gera **1 commit atômico**.
- Substituição canônica: **`@kll-master + MCP ClickUp`** (sem inventar outras tools).
- Geradores atualizados antes do passo 5.2 (regeneração).

## Critério de saída

- Zero menções a `n8n` fora de `squads/kll-rpa/`.
- 5 commits atômicos `[refac-n8n] (N/5)` no branch `refac/n8n-removal`.
- `fatos.json` atualizado com fato da refatoração concluída.
- `timeline.json` atualizado com 5 eventos (1 por commit).
- Tarefa movida `ativas/` → `concluidas/`.

## Log

- **2026-05-16** — Tarefa criada. git init executado, branch `refac/n8n-removal` criado, tag `pre-refactor-n8n-removal` aguardando primeiro commit.
- **2026-05-16** — Passo 2 concluído: 2 geradores PowerShell atualizados. Commit `[refac-n8n] (1/5) 3767cf0`.
- **2026-05-16** — Passo 3 concluído: `n8n.yaml` movido para `squads/kll-rpa/tools/` via `git mv` (rename 100% preservado); 8 referências cruzadas atualizadas em registries AIOX. Commit `[refac-n8n] (2/5) ebaf04c`.
- **2026-05-16** — Passo 4 concluído: bloco N8N removido de `.env` / `.env.example`; tool `n8n` removida das 5 definições de agente `@dev` (AIOX/codex/gemini/kimi/claude); entrada "N8N no auth" removida do `cyber-chief.md`. Commit `[refac-n8n] (3/5) 918ae80`.
- **2026-05-16** — Passo 5 concluído: 53 arquivos modificados em squads (7 config.yaml + 33 agents + 6 menções específicas + README) e Cerebelo (5 docs + 1 canvas). Commit `[refac-n8n] (4/5) 7446686`.
- **2026-05-16** — Passo 6 (validação + limpeza final): grupo C state acidental limpo (`settings.local.json` linha velha removida; `.obsidian/workspace.json` + `graph.json` removidos do tracking e gitignorados); fatos 001 e 002 gravados; timeline atualizada; tarefa movida `ativas/` → `concluidas/`. Commit `[refac-n8n] (5/5)`.
- **Resultado final:** zero menções órfãs a n8n fora de `squads/kll-rpa/`. Grupo B (4 menções) mantido como ADR/historical record por decisão aprovada no atacado.
