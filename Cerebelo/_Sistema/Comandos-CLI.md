---
type: documentacao
nome: "Comandos CLI Cerebelo"
versao: "1.0.0"
data: 2026-05-15
tags:
  - sistema
  - cli
  - automacao
---

# 🖥️ Comandos CLI do Cerebelo

Comandos invocados via `obsidian:obsidian-cli` (ou expostos pelo `@kll-master` como tools MCP) que mantêm o Cerebelo em sincronia com o estado do ClickUp / Git / Drive.

> [!warning] Todos os comandos preservam o schema
> Cada comando **valida** o front-matter contra o schema correspondente em [[Schemas/]] antes de gravar. Falha de schema = comando aborta com mensagem clara.

---

## 1. `cerebelo:nova-task`

**Função:** cria nota de task em `02-Squads/{squad}/Tasks/{TSK-YYYYMMDD-NNNN}.md` + backlink em `01-Clientes/{cliente}/`.

**Argumentos:**
- `--squad` (obrigatório) — ex.: `kll-marketing`
- `--cliente` (obrigatório) — slug, ex.: `piloto-ficticio`
- `--agente-owner` (obrigatório) — handle, ex.: `mkt-copy`
- `--tipo-demanda` (obrigatório) — slug, ex.: `criar-carrossel-instagram`
- `--clickup-id` (obrigatório)
- `--prioridade` (opcional, default `media`)
- `--sla-horas` (opcional, default conforme tipo)

**Exemplo:**

```bash
cerebelo nova-task \
  --squad kll-marketing \
  --cliente piloto-ficticio \
  --agente-owner mkt-copy \
  --tipo-demanda criar-carrossel-instagram \
  --clickup-id CU-7821 \
  --prioridade alta
```

**Output:** `TSK-20260515-0042` (task_id gerado).

**Schema aplicado:** [[Schemas/schema-task]] (Schema A).

---

## 2. `cerebelo:registrar-log`

**Função:** cria nota de log em `04-Logs-Agentes/{YYYY-MM-DD}/{agente}-{task-id}.md`.

**Argumentos:**
- `--agente` (obrigatório) — handle
- `--task-id` (obrigatório)
- `--duracao-segundos` (obrigatório)
- `--tokens-input` (obrigatório)
- `--tokens-output` (obrigatório)
- `--custo-usd` (obrigatório)
- `--status-execucao` (obrigatório) — `sucesso|erro|retry|timeout`
- `--trace-langfuse` (obrigatório)
- `--modelo-llm` (opcional, default do agente)

**Exemplo:**

```bash
cerebelo registrar-log \
  --agente mkt-copy \
  --task-id TSK-20260515-0042 \
  --duracao-segundos 47 \
  --tokens-input 2840 \
  --tokens-output 920 \
  --custo-usd 0.038 \
  --status-execucao sucesso \
  --trace-langfuse https://langfuse.kll/trace/abc123
```

**Schema aplicado:** [[Schemas/schema-log]] (Schema D).

> [!danger] Append-only
> Logs nunca são editados. Correção → emitir novo log com `status_execucao: retry`.

---

## 3. `cerebelo:atualizar-status-task`

**Função:** edita os properties `status`, `gate_humano`, `aprovador`, `data_entrega_real` da nota de task. Dispara recálculo do Base [[../00-Dashboard/Tasks Ativas]].

**Argumentos:**
- `--task-id` (obrigatório)
- `--status` (opcional) — enum
- `--gate-humano` (opcional) — `pending|approved|rejected`
- `--aprovador` (opcional, exigido se `gate-humano=approved`)
- `--data-entrega-real` (opcional, default `now()` quando status=`entregue`)

**Exemplo:**

```bash
cerebelo atualizar-status-task \
  --task-id TSK-20260515-0042 \
  --status entregue \
  --gate-humano approved \
  --aprovador Leonardo
```

**Validação:** transição de status deve respeitar máquina de estados (ver [[Schemas/schema-task#Enums permitidos]]).

---

## 4. `cerebelo:novo-cliente`

**Função:** clona `01-Clientes/_template-cliente/` → `01-Clientes/{slug}/`. Preenche `CLIENTE.md` com dados do form de onboarding.

**Argumentos:**
- `--slug` (obrigatório) — kebab-case, único
- `--nome-fantasia` (obrigatório)
- `--cnpj` (obrigatório)
- `--segmento` (obrigatório)
- `--ponto-contato` (obrigatório)
- `--servicos` (obrigatório, lista) — ex.: `marketing,diagnostico,gestao`
- `--clickup-folder-id` (opcional, preenchido depois)
- `--gdrive-folder-id` (opcional, preenchido depois)

**Exemplo:**

```bash
cerebelo novo-cliente \
  --slug padaria-bom-pao \
  --nome-fantasia "Padaria Bom Pão" \
  --cnpj 12.345.678/0001-90 \
  --segmento "Alimentação — Padaria artesanal" \
  --ponto-contato "Marcelo Bom Pão" \
  --servicos marketing,diagnostico,gestao
```

**Schema aplicado:** [[Schemas/schema-cliente]] (Schema C).

**Side effects:**
- Estrutura completa `00-Brand` a `08-Comunicacao` criada via clone.
- Status inicial: `onboarding`.
- Pop-up no Obsidian (via plugin) para Leonardo confirmar brand colors e tom de voz.

---

## 5. `cerebelo:capturar-aprendizado`

**Função:** cria nota em `03-Conhecimento/Aprendizados/{YYYY-MM-DD}-{slug}.md`. Linka aos agentes que devem aplicar.

**Argumentos:**
- `--area` (obrigatório) — enum
- `--contexto` (obrigatório) — task_id de origem
- `--cliente` (opcional) — slug
- `--impacto` (obrigatório) — `baixo|medio|alto|critico`
- `--aplicar-em` (obrigatório, lista) — handles, ex.: `mkt-copy,mkt-strategist`
- `--autor` (obrigatório) — handle do QA que detectou

**Exemplo:**

```bash
cerebelo capturar-aprendizado \
  --area marketing \
  --contexto TSK-20260515-0042 \
  --cliente piloto-ficticio \
  --impacto medio \
  --aplicar-em mkt-copy,mkt-strategist \
  --autor qa-marketing
```

**Schema aplicado:** [[Schemas/schema-aprendizado]] (Schema E).

**Side effect:** se `impacto=critico`, cria entrada espelho em [[../05-Operacao/Riscos]] no mesmo dia.

---

## 6. `cerebelo:limpar-web`

**Função:** usa `obsidian:defuddle` pra puxar conteúdo web limpo (concorrentes, referências, notícias do cliente) e salvar em `01-Clientes/{cliente}/_clipping/`.

**Argumentos:**
- `--cliente` (obrigatório) — slug
- `--url` (obrigatório)
- `--titulo` (opcional, default extraído da página)
- `--tags` (opcional, lista) — ex.: `concorrente,noticia`

**Exemplo:**

```bash
cerebelo limpar-web \
  --cliente piloto-ficticio \
  --url https://padariaestrela.com.br/cardapio \
  --titulo "Cardápio Padaria Estrela (concorrente)" \
  --tags concorrente,referencia
```

**Output:** `01-Clientes/piloto-ficticio/_clipping/2026-05-15-cardapio-padaria-estrela.md` com markdown limpo via Defuddle.

---

## Como invocar via `@kll-master` no ClickUp

Cada comando é exposto como **tool MCP** do `@kll-master`. Agentes (L1-L5) não chamam o CLI diretamente — eles invocam a tool no `@kll-master`, que valida payload contra o schema e roda o CLI subjacente (`obsidian:obsidian-cli`).

Exemplo de invocação (do ponto de vista do agente):

```yaml
tool: kll-master.cerebelo.nova-task
input:
  squad: kll-marketing
  cliente: piloto-ficticio
  agente_owner: mkt-copy
  tipo_demanda: criar-carrossel-instagram
  # ...demais campos validados contra schema-task.md
```

O `@kll-master` é a única superfície de orquestração interna — não há webhook HTTP externo. Quando precisar disparar comando do ClickUp diretamente (ex.: status change), o `@kll-master` faz polling/subscrição via MCP ClickUp.

## Códigos de erro

| Código | Significado | Ação |
|---|---|---|
| `E-SCHEMA-001` | Front-matter inválido | Agente revisa propertys obrigatórios |
| `E-WIKILINK-002` | Wikilink referência nota inexistente | Agente cria nota destino antes |
| `E-CLIENTE-003` | `cliente_id` não existe | Rodar `cerebelo:novo-cliente` antes |
| `E-DUP-004` | task_id já existe | Erro interno do `@kll-master` — escalar |
| `E-ENUM-005` | Valor fora do enum | Consultar schema |

## Backlinks

- [[Schemas/schema-task]]
- [[Schemas/schema-agente]]
- [[Schemas/schema-cliente]]
- [[Schemas/schema-log]]
- [[Schemas/schema-aprendizado]]
- [[../05-Operacao/Stack-Tecnico]]
