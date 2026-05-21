---
type: schema
nome: "ClickUp Schema — Esquadrão KLL Operação"
versao: "1.0.0"
data_criacao: 2026-05-17
fonte_verdade: ClickUp
ultima_validacao_mcp: 2026-05-18
tags:
  - schema
  - clickup
  - infraestrutura
---

# ClickUp Schema — Esquadrão KLL Operação

> [!info] Fonte de verdade
> Os IDs abaixo foram capturados via `clickup_get_workspace_hierarchy` no MCP. Qualquer divergência entre este arquivo e o ClickUp = ClickUp ganha (princípio P1). Atualize este arquivo após qualquer mudança estrutural.

## Hierarquia

| Camada | Nome | ID |
|---|---|---|
| Workspace | (root) | `90132972793` |
| Space | Esquadrão KLL Operação | `901313811148` |
| Folder | Squads | `901318254254` |

### Lists (8 squads, dentro do folder `Squads`)

| Squad | List name | List ID | URL |
|---|---|---|---|
| kll-marketing | Marketing | `901327244882` | https://app.clickup.com/90132972793/v/l/li/901327244882 |
| kll-diagnostico | Diagnóstico | `901327244883` | https://app.clickup.com/90132972793/v/l/li/901327244883 |
| kll-gestao | Gestão | `901327244884` | https://app.clickup.com/90132972793/v/l/li/901327244884 |
| kll-juridico | Jurídico | `901327244885` | https://app.clickup.com/90132972793/v/l/li/901327244885 |
| kll-contabil | Contábil | `901327244886` | https://app.clickup.com/90132972793/v/l/li/901327244886 |
| kll-tributario | Tributário | `901327244888` | https://app.clickup.com/90132972793/v/l/li/901327244888 |
| kll-ia | IA | `901327244889` | https://app.clickup.com/90132972793/v/l/li/901327244889 |
| kll-rpa | RPA | `901327244890` | https://app.clickup.com/90132972793/v/l/li/901327244890 |

### List arquivada (gerada automaticamente pelo ClickUp)

| Nome atual | ID original | Status |
|---|---|---|
| `_arquivo-list-padrao-clickup` | `901327244844` | Renomeada de "List" → ignorada pelo Esquadrão. Não usar. |

---

## Statuses (nível Space, herdados em todas as lists)

| Nome UI | Nome API | Tipo ClickUp | Cor |
|---|---|---|---|
| AGUARDANDO TRIAGEM | `aguardando triagem` | not_started | cinza |
| EM EXECUÇÃO | `em execução` | active | azul |
| EM QA | `em qa` | active | ciano |
| AGUARDANDO APROVAÇÃO | `aguardando aprovação` | active | laranja |
| REPROVADO | `reprovado` | active | vermelho |
| APROVADO | `aprovado` | done | verde |
| ARQUIVADO | `arquivado` | closed | cinza escuro |

### Convenção UI ↔ API (atenção)

A UI do ClickUp mostra os status em **MAIÚSCULO**, mas a API REST do ClickUp normaliza para **minúsculo sem acentos**. Agentes que chamam `clickup_update_task` ou similares **DEVEM** usar a forma API (coluna "Nome API" acima).

Exemplo correto:

```yaml
# ❌ ERRADO (a API rejeita)
status: "EM EXECUÇÃO"

# ✅ CORRETO
status: "em execução"
```

Esta convenção espelha o `fato-009` do projeto Aios npm de referência.

---

## Custom Fields (nível Folder "Squads", herdados nas 8 lists)

> [!success] Status: `pending_manual_creation: false`
> Todos os 8 fields foram criados manualmente via UI ClickUp em 2026-05-17 e validados via MCP `clickup_get_custom_fields` em 2026-05-18. Herdamento Folder → Lists confirmado (Marketing list `901327244882` retorna os mesmos 8 IDs).

| Nome | ID | Tipo (API) | Tipo (UI ClickUp) | pending_manual |
|---|---|---|---|---|
| Cliente | `399bc3e7-2466-4183-8a65-0e60192ba07f` | `short_text` | Short text | `false` |
| Tipo de Demanda | `412f1a6e-8055-4d38-bce3-09d85ed1b59b` | `short_text` | Short text | `false` |
| SLA | `39b90cb1-65e1-44e6-9f88-ea8cdaaf2272` | `date` | Date | `false` |
| Prioridade | `d88721e1-62cc-4223-84da-82a5ebd7ddeb` | `drop_down` | Dropdown (single) | `false` |
| Agente Responsável | `70585812-0b98-4f63-8157-43f6410d5a2e` | `short_text` | Short text | `false` |
| Output Path | `cc167197-5031-4807-9ad3-6f9860eb23f7` | `short_text` | Short text | `false` |
| Notas de Revisão | `3158fc0b-6fc7-451b-83e6-5383e4946cf2` | `text` | Text Area | `false` |
| Etapa a Refazer | `608a1dc2-4578-4d9a-95ef-9a441a6ac4ed` | `drop_down` | Dropdown (single) | `false` |

### Opções dos dropdowns

**Prioridade** (`d88721e1-62cc-4223-84da-82a5ebd7ddeb`, single-select, sem default):

| Ordem | Valor | Cor (API) | option_id |
|---|---|---|---|
| 0 | Baixa | `#8dcec3` | `22b5eb0c-e184-4585-a6d3-9eca19289c5e` |
| 1 | Média | `#ffaa7d` | `f22b1f91-9bed-4639-983c-88556e45afad` |
| 2 | Alta | `#e5484d` | `8d725020-aab7-476a-9f15-8fe723605ca6` |
| 3 | Urgente | `#e93d82` | `715a015b-c492-45e3-973c-7abbee4d1163` |

**Etapa a Refazer** (`608a1dc2-4578-4d9a-95ef-9a441a6ac4ed`, single-select, default = `nenhuma`):

| Ordem | Valor | Cor (API) | option_id |
|---|---|---|---|
| 0 | nenhuma | `#8d8d8d` | `ba7521da-8061-4922-a1d3-f4be0553614f` |
| 1 | Briefing | `#0091ff` | `520c39ba-83f1-466a-96af-534dba56ae1f` |
| 2 | Pesquisa | `#ab4aba` | `a4d65d56-1ae4-4556-8de3-37281d548ea0` |
| 3 | Execução | `#f76808` | `85f45e07-b7e3-4f73-bd8e-ba38aeeff647` |
| 4 | QA | `#ffc53d` | `9884391a-df46-4e71-aa09-cae4e0540cc3` |
| 5 | Tudo | `#e5484d` | `eba853b5-1aca-41d5-b0ec-f62a30939c9a` |

### Regra de comportamento (a desativar em UI)

Para cada um dos 8 fields, em "Configurações avançadas":

- ❌ `Preencher automaticamente quando as tarefas são criadas`
- ❌ `Atualizar automaticamente quando as tarefas mudarem`
- ❌ `Preencher tarefas existentes automaticamente`

Motivo: `@kll-master` é o único agente autorizado a escrever em tasks. Auto-fill = ghost-write inconsistente com P1 (ClickUp = estado, agentes escrevem o estado).

---

## Backlinks

- [[../05-Operacao/Stack-Tecnico]] — papel do ClickUp na arquitetura
- [[../05-Operacao/Refatoracao-n8n-para-kll-master]] — refac que estabeleceu MCP ClickUp como única superfície de orquestração
- [[Comandos-CLI]] — comandos que o `@kll-master` expõe sobre essa estrutura

## Histórico

- **2026-05-17** — Schema criado. Space + Folder + 8 Lists criados via MCP. List padrão "List" renomeada para `_arquivo-list-padrao-clickup`. Statuses criados na UI pelo humano (7 statuses, validação visual). Custom fields aguardando criação manual UI.
- **2026-05-18** — 8 custom fields criados manualmente no Folder Squads validados via MCP `clickup_get_custom_fields`. IDs reais inseridos. Herdamento Folder → Lists confirmado (Marketing list retorna os mesmos 8 fields). Fase 2 fechada — `pending_manual_creation: false` em todos os 8 fields.
