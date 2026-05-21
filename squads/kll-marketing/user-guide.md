# Guia de uso — `kll-marketing`

Este guia mostra como acionar o squad de marketing da KLL em operação real, via ClickUp + `@kll-master` (MCP) + agentes Claude.

## Pré-requisitos

- Cliente ativo cadastrado em `/clients/{cliente}/` (sub-vault Obsidian + folder Drive + folder ClickUp).
- `@mem-context-loader` (L4) com pacote de contexto do cliente atualizado.
- ClickUp com custom fields: `Cliente`, `Área`, `Tipo`, `SLA`, `Prioridade`.
- Trace Langfuse configurado para o projeto.

## Comandos disponíveis

Comandos slash dentro de uma sessão Claude com o squad ativo:

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos do squad |
| `*strategist` | Ativa `@mkt-strategist` |
| `*copy` | Ativa `@mkt-copy` |
| `*art` | Ativa `@mkt-art-director` |
| `*social` | Ativa `@mkt-social` |
| `*traffic` | Ativa `@mkt-traffic` |
| `*seo` | Ativa `@mkt-seo` |
| `*analyst` | Ativa `@mkt-analyst` |
| `*task {task-id}` | Executa uma task do squad |
| `*handoff` | Entrega ao próximo agente do fluxo |
| `*qa` | Envia output corrente para `@qa-marketing` |
| `*exit` | Sai do squad |

## Exemplo 1 — Criar carrossel de Instagram

**Trigger ClickUp:** task "Carrossel Instagram — {tema}" na folder do cliente.

```text
@kll-master lê task via MCP ClickUp
  → @kll-master roteia para @dir-marketing
  → @dir-marketing carrega contexto do cliente via @mem-context-loader
  → quebra task em subtasks:
       1. @mkt-strategist → ângulo + estrutura narrativa (SB7 quando aplicável)
       2. @mkt-copy → 8 slides com hook + body + CTA
       3. @mkt-art-director → briefing visual (paleta, tipografia, prompts IA)
       4. @mkt-social → adaptação para feed/stories/reels
  → @qa-marketing roda checklists/qa-marketing.md
  → gate humano no ClickUp
  → @comm-drive sobe arquivos finais na pasta do cliente
  → @comm-clickup atualiza task = "Entregue"
```

**Output final:** PDF + assets soltos na pasta `Drive/{cliente}/marketing/carrosseis/{YYYY-MM-DD}/`.

## Exemplo 2 — Briefing de campanha de tráfego

```text
@mkt-strategist define objetivo (lead, conversão, awareness) + persona + jornada
  → @mkt-traffic monta briefing de campanha (objetivo Meta/Google, públicos, criativos, budget, KPIs)
  → @qa-marketing valida pelo checklist
  → humano aprova → @comm-drive entrega briefing
```

## Exemplo 3 — Relatório mensal de performance

```text
@mkt-analyst consolida dados (Meta, Google Ads, GA4, redes orgânicas)
  → gera relatório no template templates/relatorio-performance.md
  → @qa-marketing revisa
  → humano aprova
  → @comm-gmail envia ao stakeholder do cliente + @comm-drive arquiva
```

## Onde encontrar logs

- **ClickUp:** task com `trace_id` no campo "Langfuse Trace".
- **Langfuse:** `https://langfuse.kll.internal/traces/{trace_id}`.
- **Obsidian:** `/04-Logs-Agentes/{YYYY-MM-DD}/<handle>-<task-id>.md`.

## O que NÃO fazer

- Não acionar `@mkt-copy` sem o output do `@mkt-strategist` (vai gerar copy sem estratégia).
- Não pular o gate humano para "agilizar" — princípio inegociável.
- Não acionar dois clientes na mesma sessão — sempre fechar contexto e abrir nova sessão.
- Não pedir para o `@mkt-analyst` planejar — ele só lê dados.
