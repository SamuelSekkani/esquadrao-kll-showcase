---
type: agente
handle: "@xxx-xxx"
display_name: "Display Name"
codename: ""
layer: L2
squad: "[[02-Squads/kll-{nome}/README]]"
director: "[[02-Squads/kll-{nome}/Agentes/dir-{nome}]]"
qa: "[[02-Squads/kll-{nome}/Agentes/qa-{nome}]]"
status: ativo
versao: "1.0.0"
modelo_llm: "claude-sonnet-4-7"
ultima_execucao:
tasks_executadas: 0
taxa_aprovacao: 0
tags:
  - agente
---

# {Display Name} (`{handle}`)

> [!info] Resumo
> 1-2 frases sobre o papel deste agente no squad.

## Especialidade

O que este agente **faz**.

## Não faz

O que este agente **não faz** (e delega para quem).

## Frameworks que aplica

- [[03-Conhecimento/Frameworks/...]]

## Tasks que executa

| Task | Encadeamento |
|---|---|
| `nome-da-task` | upstream → este → downstream |

## Integração com Cerebelo

1. **Antes:** recebe pacote de [[02-Squads/kll-ia/Agentes/ai-architect|@mem-context-loader]] do cliente ativo.
2. **Durante:** cria nota em `02-Squads/{squad}/Tasks/{task-id}.md` (schema A).
3. **Outputs intermediários:** salva em `01-Clientes/{cliente}/0X-{area}/` com wikilink reverso.
4. **Após:** registra log em `04-Logs-Agentes/{YYYY-MM-DD}/{handle}-{task-id}.md` (schema D).
5. **Aprendizado:** se identificou padrão, cria nota em `03-Conhecimento/Aprendizados/` (schema E).

## Source

Definição canônica do agente: `squads/kll-{nome}/agents/{handle-sem-arroba}.md`

## Histórico

- {YYYY-MM-DD} — v1.0.0 — Criação inicial.
