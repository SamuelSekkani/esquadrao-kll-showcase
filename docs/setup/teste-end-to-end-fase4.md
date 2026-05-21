# Teste End-to-End — Fase 4 (pioneer kll-marketing)

> Passo-a-passo do **primeiro teste real** do Esquadrão KLL no fim da Fase 4.
> Squad pioneer: `kll-marketing`. Cliente sintético: `acme-teste`.

---

## Pré-requisitos

- ✅ Fases 1, 2, 3 commitadas (na branch `main`).
- ✅ Fase 4 commitada (na branch `fase4/kll-master-e2e`).
- ✅ MCP ClickUp ativo (verificar `.claude/settings.local.json` tem `mcp__clickup__*`).
- ✅ Você tem permissão de criar tasks no Space `Esquadrão KLL Operação`.
- ⚠️ Cliente sintético: use `acme-teste` (não usa cliente real no primeiro teste).

---

## Passo 1 — Criar a task no ClickUp

### 1.1 — Abrir a list correta

URL direta da list Marketing:
```
https://app.clickup.com/90132972793/v/l/li/901327244882
```

### 1.2 — Clicar em "+ Add task" ou "Nova tarefa"

### 1.3 — Preencher o nome da task

Sugestão realista:
```
Teste E2E Fase 4 — Carrossel Black Friday acme-teste
```

### 1.4 — Preencher os 5 campos obrigatórios

| Campo | Valor sugerido |
|---|---|
| **Cliente** | `acme-teste` |
| **Tipo de Demanda** | `carrossel-instagram` |
| **SLA** | (hoje + 2 dias) |
| **Prioridade** | `Média` |
| **Output Path** | `clientes/acme-teste/marketing/2026-05/carrossel-bf-e2e.md` |

### 1.5 — Status inicial

Deixe como `AGUARDANDO TRIAGEM` (a UI mostra MAIÚSCULO; API armazena `aguardando triagem`).

### 1.6 — Pegar o `task_id`

Depois de criar, abra a task. URL fica algo como:
```
https://app.clickup.com/t/86f1234abc
                            ^^^^^^^^^^^^
                            essa parte é o task_id
```

Anote.

---

## Passo 2 — Disparar o squad via Claude Code

No terminal do Claude Code, rode (substitua `{TASK_ID}` pelo real):

```
@kll-master *route {TASK_ID}
```

Exemplo:
```
@kll-master *route 86f1234abc
```

### O que esperar no terminal

```
🎯 Nexus aqui. Task 86f1234abc roteada pra @dir-marketing. Squad: kll-marketing. — Nexus, routing 🎯
```

Depois disso, `@dir-marketing` assume e despacha `squad-orchestrator`. Cada agente vai narrar handoff no terminal.

---

## Passo 3 — Monitorar a execução

### 3.1 — No terminal do Claude Code

Os agentes vão emitir logs estruturados. Você vê:
- Quem está mexendo agora.
- Que decisão tomou.
- Quem é o próximo.

### 3.2 — No ClickUp Activity

Abrir a task e clicar em "Activity" ou "Atividade". Cada handoff aparece como comment do agente correspondente, exemplos:

```
🎯 @kll-master roteando pra @dir-marketing. Cliente: acme-teste | Tipo: carrossel-instagram | SLA: 2026-05-20
```
```
🎯 @dir-marketing: demanda marketing identificada. Tipo='carrossel-instagram'. Disparando squad-orchestrator.
```
```
@squad-orchestrator: wave 1 — handoff pra @mkt-strategist.
```
```
@mkt-strategist: brief estratégico produzido. → @mkt-copy
```
```
@mkt-copy: copy de 7 slides produzida. → @mkt-analyst
```
```
@mkt-analyst: KPIs definidos (alcance, engajamento, CTR). → @qa-marketing
```
```
@qa-marketing: checklist 8/8 ✅ → aguardando aprovação.
```

### 3.3 — No campo `Agente Responsável`

Muda conforme o handoff. Você consegue ver em tempo real quem está mexendo.

### 3.4 — Status da task (transições esperadas)

```
aguardando triagem  →  em execução  →  em qa  →  aguardando aprovação
     (você)            (pipeline)     (qa)        (PARA — você decide)
```

---

## Passo 4 — Aprovar ou rejeitar

### 4.1 — Output principal

Vai estar salvo em:
```
clientes/acme-teste/marketing/2026-05/carrossel-bf-e2e.md
```

(Caminho que você definiu em `Output Path`.)

### 4.2 — Avaliar

Leia o artefato. Se está bom:

- UI ClickUp → muda status pra `APROVADO`.

Se está ruim:

- UI ClickUp → muda status pra `REPROVADO`.
- Ou: muda `Etapa a Refazer` (Briefing / Pesquisa / Execução / QA / Tudo) + volta status pra `em execução` → o pipeline retoma do ponto.

---

## Passo 5 — Onde olhar logs estruturados

| Arquivo | Conteúdo |
|---|---|
| `Cerebelo/04-Logs-Agentes/2026-05-18/dir-marketing-{task_id}.md` | log do diretor |
| `Cerebelo/04-Logs-Agentes/2026-05-18/squad-orchestrator-{task_id}-wave1.md` | wave 1 do orchestrator |
| `Cerebelo/04-Logs-Agentes/2026-05-18/mkt-strategist-{task_id}.md` | brief estratégico |
| `Cerebelo/04-Logs-Agentes/2026-05-18/mkt-copy-{task_id}.md` | execução textual |
| `Cerebelo/04-Logs-Agentes/2026-05-18/mkt-analyst-{task_id}.md` | KPIs |
| `Cerebelo/04-Logs-Agentes/2026-05-18/qa-marketing-{task_id}.md` | veredito QA + checklist |

Logs são **append-only** — nunca editados depois de criados.

---

## Cenários esperados de falha

### Cenário A — `kll-master` aborta com "list_id desconhecida"

**Causa:** Task criada fora das 8 lists válidas (ex: alguém criou direto no Space sem entrar numa list).
**Fix:** Mova a task pra `Marketing` (`901327244882`) e rode `*route` de novo.

### Cenário B — `dir-marketing` retorna "tipo não suportado"

**Causa:** `Tipo de Demanda` que você preencheu não bate com a tabela de classificação.
**Fix:** Use um dos termos: `carrossel`, `post`, `social`, `campanha`, `ads`, `copy`, `headline`, `seo`, `relatorio`, `calendario editorial`.

### Cenário C — QA aprovou mas status ficou em `em qa`

**Causa:** Bug no orchestrator ao mover status pra `aguardando aprovação`.
**Fix:** Manualmente mude o status na UI ClickUp pra `AGUARDANDO APROVAÇÃO`. Reporte o bug.

### Cenário D — Pipeline parou no meio e não retomou

**Causa:** Algum agente abortou silenciosamente.
**Fix:** Verifica logs do agente em `Cerebelo/04-Logs-Agentes/`. Setar `Etapa a Refazer` + status `em execução` retoma.

---

## Pós-teste

Depois do primeiro teste e2e bem-sucedido (ou com bugs documentados):

1. Anotar resultado em `Cerebelo/_Sistema/fatos.json` como `fato-008` (resultado do primeiro e2e).
2. Anotar evento em `timeline.json`.
3. Se PASS: mergear `fase4/kll-master-e2e` em `main`.
4. Se FAIL: criar tarefa de bugfix em `Cerebelo/_Sistema/tarefas/ativas/`.

---

## Comando resumido (cola-e-cola)

```
@kll-master *route {TASK_ID}
```

Substitua `{TASK_ID}` pelo ID real da task criada no ClickUp (parte da URL após `/t/`).
