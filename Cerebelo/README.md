---
type: indice
nome: "Cerebelo — Segundo Cérebro do Esquadrão KLL"
versao: "1.0.0"
data_criacao: 2026-05-15
tags:
  - indice
  - raiz
---

# 🧠 Cerebelo

> [!info] O que é
> Segundo cérebro persistente do Esquadrão KLL. Lugar único onde Leonardo abre o Obsidian e vê **tudo**: clientes ativos, tasks em execução por squad, outputs entregues, logs por agente, frameworks, aprendizados, riscos, métricas.

## Princípio operacional

```
ClickUp  = estado / workflow (máquina lê)
Cerebelo = conhecimento / output (humano lê)
Git      = código / definição dos agentes
```

> [!warning] ClickUp é fonte de verdade de estado
> Cerebelo **reflete**, não comanda. Divergência → ClickUp ganha. Webhook ClickUp → atualiza Cerebelo, nunca o contrário.

## Mapa do Cerebelo

| Pasta | Função | Entrada |
|---|---|---|
| [[00-Dashboard/README\|00-Dashboard]] | 5 Bases (dashboards visuais) | [[00-Dashboard/Tasks Ativas\|Tasks Ativas]] |
| [[01-Clientes/README\|01-Clientes]] | 1 sub-pasta por cliente, contexto isolado | [[01-Clientes/piloto-ficticio/CLIENTE\|Piloto fictício]] |
| [[02-Squads/README\|02-Squads]] | Espelho dos 8 squads (52 agentes mapeados) | [[02-Squads/kll-marketing/README\|kll-marketing]] |
| [[03-Conhecimento/README\|03-Conhecimento]] | Frameworks, casos, aprendizados (base de RAG) | [[03-Conhecimento/Frameworks/README\|Frameworks]] |
| [[04-Logs-Agentes/README\|04-Logs-Agentes]] | Log diário particionado | (vazio até primeira execução) |
| [[05-Operacao/README\|05-Operacao]] | Operação interna KLL | [[05-Operacao/Princípios\|Princípios]] |
| [[06-Canvas/README\|06-Canvas]] | 4 canvases visuais navegáveis | [[06-Canvas/Arquitetura-6-Camadas.canvas\|Arquitetura 6 Camadas]] |
| [[_Sistema/README\|_Sistema]] | Meta — schemas, templates, comandos CLI | [[_Sistema/Comandos-CLI\|Comandos CLI]] |

## Atalhos

- **Quero ver tasks em execução agora:** [[00-Dashboard/Tasks Ativas]]
- **Quero criar nova task:** [[_Sistema/Comandos-CLI#1 cerebelo nova-task|`cerebelo:nova-task`]]
- **Quero entender a arquitetura:** [[06-Canvas/Arquitetura-6-Camadas.canvas]]
- **Quero ver o roadmap:** [[05-Operacao/Roadmap]]
- **Quero ver riscos:** [[05-Operacao/Riscos]]
- **Quero validar o Cerebelo:** [[01-Clientes/piloto-ficticio/CLIENTE#Notas para Leonardo (validação do Cerebelo)]]

## Como agentes escrevem aqui

Todo agente, ao executar qualquer task, escreve no Cerebelo via skills `obsidian:*`:

1. **Antes:** [[02-Squads/kll-ia/Agentes/ai-architect|@mem-context-loader]] carrega `01-Clientes/{cliente}/CLIENTE.md`.
2. **Durante:** agente cria nota em `02-Squads/{squad}/Tasks/{task-id}.md` (schema A).
3. **Outputs intermediários:** salva em `01-Clientes/{cliente}/0X-{area}/`.
4. **Após:** registra log em `04-Logs-Agentes/{YYYY-MM-DD}/`.
5. **Aprendizado:** se padrão útil, cria nota em `03-Conhecimento/Aprendizados/`.

Ver [[_Sistema/Comandos-CLI]] para automação completa.

## Princípios não-negociáveis

Ver [[05-Operacao/Princípios]]. Resumo:

- **P1** — ClickUp é estado, Cerebelo é conhecimento, Git é código.
- **P2** — Especialista único por etapa.
- **P3** — Gate humano em toda entrega final.
- **P4** — Isolamento absoluto de cliente.
- **P5** — Áreas reguladas têm disclaimer obrigatório.
- **P6** — Sem invenção.
- **P7** — Observabilidade obrigatória.
- **P8** — Aprendizado capturado é aprendizado aplicado.
- **P9** — Orçamento por cliente.
- **P10** — Reversibilidade.

## Stack que sustenta

Ver [[05-Operacao/Stack-Tecnico]].

## Versão

`v1.0.0` — Build inicial (Fases 1-6) em 2026-05-15.
