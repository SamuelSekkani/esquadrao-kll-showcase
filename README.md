# Esquadrão KLL

> Centro de operações de marketing orientado por IA: **62 agentes**, **8 squads**, daemon de polling em produção e pipeline ponta-a-ponta de tarefa no ClickUp → execução por squad → notificação para aprovação humana.

![Status](https://img.shields.io/badge/status-production-success)
![Phase](https://img.shields.io/badge/phase-7%2F7%20complete-blue)
![Framework](https://img.shields.io/badge/framework-AIOX%20v5.2.4-purple)
![Agents](https://img.shields.io/badge/agents-62-orange)

---

## Sumário

- [O que é](#o-que-é)
- [Como funciona](#como-funciona-em-um-diagrama)
- [Os 62 agentes](#os-62-agentes)
- [Os 8 squads](#os-8-squads)
- [Jornada de construção](#jornada-de-construção)
- [Stack técnica](#stack-técnica)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Princípios operacionais](#princípios-operacionais)
- [Estado atual](#estado-atual)
- [Sobre este showcase](#sobre-este-showcase)

---

## O que é

**Esquadrão KLL** é um centro de operações de IA em produção que entrega ativos de marketing (carrosséis, copy, peças visuais, estratégias) para clientes reais de uma consultoria empresarial. Roda autônomo na maior parte do tempo, com humanos como gates estratégicos em pontos específicos do fluxo.

O sistema transforma uma task no ClickUp em uma entrega finalizada — sem o humano clicar em prompts pelo caminho.

**Não é um chatbot. É uma ops center.** A diferença está em três coisas:

1. **Polling daemon em VPS** detecta trabalho novo sem o humano abrir o terminal
2. **Roteamento determinístico** (não-LLM) baseado em custom fields do ClickUp escolhe o squad correto
3. **Estado persistido** em registros JSON (`fatos.json`, `timeline.json`, `agents-registry.json`) — toda decisão, fato empírico e marco fica rastreável

---

## Como funciona (em um diagrama)

```
┌──────────────────────────────────────────────────────────────────┐
│  HUMANO cria task no ClickUp                                     │
│  Custom fields obrigatórios:                                     │
│    Cliente | Tipo de Demanda | SLA | Prioridade |                │
│    Agente Responsável | Output Path | Notas de Revisão |         │
│    Etapa a Refazer                                               │
└──────────────────────────────────────────────────────────────────┘
                              │
                              ▼  (a cada 5 min, configurável)
                ┌─────────────────────────────────┐
                │  POLLING DAEMON (Python, VPS)   │
                │  tools/polling/run.py           │
                │  systemd, whitelist 48h         │
                └─────────────────────────────────┘
                              │
                              ▼
                ┌─────────────────────────────────┐
                │  @kll-master (Nexus, L0)        │
                │  Routing por Tipo + Cliente     │
                └─────────────────────────────────┘
                              │
                              ▼
        ┌──────────────────────────────────────────────┐
        │  Squad Orchestrator (L2-orchestrator)        │
        │  Coordena 3-7 especialistas L2 + QA L3       │
        └──────────────────────────────────────────────┘
                  │           │              │            │
                  ▼           ▼              ▼            ▼
            ┌────────┐  ┌────────┐    ┌────────────┐  ┌─────┐
            │Strategy│  │  Copy  │    │Art Director│  │Social│
            │  (L2)  │  │  (L2)  │    │ Imagen 4   │  │ (L2)│
            └────────┘  └────────┘    └────────────┘  └─────┘
                              │
                              ▼
                ┌─────────────────────────────────┐
                │  QA (L3) — gate técnico         │
                │  Reprovado → "Etapa a Refazer"  │
                └─────────────────────────────────┘
                              │
                              ▼
                ┌─────────────────────────────────┐
                │  Output → clientes/{slug}/...   │
                │  Status → "aguardando aprovação"│
                └─────────────────────────────────┘
                              │
                              ▼
                ┌─────────────────────────────────┐
                │  @comm-gmail (Hermes, L5)       │
                │  Email institucional via SMTP   │
                │  "Revisar" — nunca "aprovado"   │
                └─────────────────────────────────┘
                              │
                              ▼
                ┌─────────────────────────────────┐
                │  HUMANO aprova/reprova ClickUp  │
                │  Reprovado → Etapa a Refazer    │
                │  Daemon detecta → volta ao loop │
                └─────────────────────────────────┘
```

---

## Os 62 agentes

Organizados em **6 camadas** (L0 → L5) com responsabilidades estritamente separadas:

| Camada | Função | Quantidade |
|---|---|---|
| **L0** | `@kll-master` (codename **Nexus**) — orquestrador raiz | 1 |
| **L1** | Diretores de squad — visão estratégica + handoff para L2 | 8 |
| **L2-orchestrator** | Orquestradores de squad — sequenciam L2 especialistas | 8 |
| **L2** | Especialistas refinados (personas, frameworks, disclaimers) | 36 |
| **L3** | QAs — gate técnico por squad | 8 |
| **L5** | `@comm-gmail` (codename **Hermes**) — comunicação institucional | 1 |

**Total: 62 agentes catalogados em [`Cerebelo/_Sistema/agents-registry.json`](Cerebelo/_Sistema/agents-registry.json)** (v1.3.0).

Cada agente tem `status: refined` (persona + frameworks + disclaimers) ou `status: generic` (instância de template). Squads regulados (`kll-juridico`, `kll-contabil`, `kll-tributario`) carregam flag `regulated: true` e disclaimer obrigatório; `kll-tributario` ainda carrega `sandbox: true` (aviso adicional de não-aconselhamento).

---

## Os 8 squads

| Squad | Foco | Regulado |
|---|---|---|
| `kll-marketing` | Estratégia, copy, art direction (Imagen 4), social, tráfego, SEO, analytics | — |
| `kll-diagnostico` | Diagnóstico de negócio, marca 360°, estratégia | — |
| `kll-gestao` | Financeiro, comercial, OKR, pessoas, processos | — |
| `kll-juridico` | Compliance, contratos, empresarial, trabalhista | ✓ |
| `kll-contabil` | Fiscal, folha, DRE, empresa aberta | ✓ |
| `kll-tributario` | Planejamento, elisão, recovery, internacional | ✓ (sandbox) |
| `kll-ia` | AI architect, prompt engineering, training, evaluation | — |
| `kll-rpa` | RPA development, integração, monitoring (única ilha onde n8n sobreviveu) | — |

Cada squad segue a estrutura padrão:
- 1 Director (L1) — visão estratégica
- 1 Squad Orchestrator (L2-orchestrator) — sequenciamento
- 3-7 Especialistas (L2) — execução refinada
- 1 QA (L3) — gate de qualidade

Definições completas em [`squads/`](squads/). Templates base em [`squads/_templates/`](squads/_templates/).

---

## Jornada de construção

> Sete fases, ~30 dias, ~80 commits atômicos. Cada fase tem **fatos empíricos** registrados em [`Cerebelo/_Sistema/fatos.json`](Cerebelo/_Sistema/fatos.json) e marcos em [`timeline.json`](Cerebelo/_Sistema/timeline.json).

### Fase 1 — Limpeza n8n (2026-05-16)
Removida orquestração n8n da operação interna. **165 menções processadas** em 5 commits atômicos. n8n preservado **apenas** em `kll-rpa` (única ilha onde faz sentido). Tag `pre-refactor-n8n-removal` como ponto de rollback.

### Fase 2 — Fundação ClickUp (2026-05-17)
Estrutura criada via MCP: **1 Space + 1 Folder + 8 Lists + 8 custom fields** (Cliente, Tipo de Demanda, SLA, Prioridade, Agente Responsável, Output Path, Notas de Revisão, Etapa a Refazer). Herdamento Folder→Lists validado empiricamente.

**Fato empírico (fato-003):** statuses do ClickUp **preservam acentuação portuguesa** — `'em execução'`, `'aguardando aprovação'`, etc. Agentes DEVEM usar strings exatamente como aceitas pela API.

### Fase 3 — Templates + 24 agentes orquestradores (2026-05-18)
**4 templates base** (director, orchestrator, qa, agent-l2). **24 agentes genéricos** instanciados em 8 squads (3 por squad). **36 especialistas refinados** com codinomes, frameworks proprietários e disclaimers para squads regulados.

### Fase 4 — @kll-master (Nexus, L0)
Orquestrador raiz adicionado. Rota tasks por `Tipo de Demanda` + `Cliente` para o squad correto. Single-source-of-truth de routing — squad orchestrators não decidem rota, só executam.

### Fase 5 — Imagen 4 + Brand Dinâmica (2026-05-19)
@mkt-art-director migrado de **Imagen 3 (deprecated)** para **Imagen 4** (`imagen-4.0-generate-001`).
- Auth mudou de query string `?key=` para header `x-goog-api-key`
- `safetyFilterLevel` removido do body
- PRE-FLIGHT obrigatório: lê custom field `Cliente` → carrega brand de `CLIENTE.md` → aplica paleta/léxico/restrições no prompt em runtime
- Fallback estrito: aborta se cliente não onboardado (nunca usa fallback hardcoded)

**Fato empírico crítico (fato-014):** Imagen 4 **renderiza códigos hex** (`#9E7F3E`) como texto visível mesmo quando confinados a blocos isolados. **Solução não é isolar — é remover.** Princípio `CRITICAL_RULE_ZERO_HEX` adicionado: agente traduz hex → descriptor semântico ("verde-noite", "papel envelhecido") antes de submeter.

Custo: **~$0.04/imagem** | **~$0.40/carrossel de 10 slides** | **~$12.80/32 carrosséis**.

### Fase 6 — Polling Daemon (tools/polling/)
**Daemon Python 3.11** em VPS Hostinger via systemd:
- Loop a cada 5 min (configurável via `POLLING_FREQUENCY_SECONDS`)
- Detecta tasks em `'aguardando triagem'` ou `'reprovado'` (com `Etapa a Refazer` setada)
- Dispara squad via `claude -p` (CLI headless)
- 3 steps com timeout: `route` → `receive-demand` → `run-squad`
- **Whitelist 48h** no email do creator nas primeiras 48h após start — evita spam de tasks de teste
- Heartbeat + state JSON em `tools/polling/heartbeat.json` e `state.json`

### Fase 7 — @comm-gmail (Hermes, L5)
Primeiro agente da camada **L5 (Comunicação)**. Envia emails institucionais via Gmail SMTP (App Password + 2FA obrigatório).

**3 templates HTML:** `aguardando-aprovacao`, `reprovado-retorno`, `escalacao`.

**Princípio inegociável (fato-015 candidato):** emails sempre dizem **"revisar"** — nunca "aprovado". Decisão de aprovação **sempre** fica com o humano no ClickUp. Nenhum agente da camada L5 escreve aprovação por conta própria.

---

## Stack técnica

| Camada | Tecnologia |
|---|---|
| Framework de agentes | [AIOX](https://www.npmjs.com/package/aiox-core) v5.2.4 (Constitution + Agent Authority enforcement) |
| Runtime de agentes | Claude Code CLI (`claude -p`) |
| Polling daemon | Python 3.11 + `requests` (sem framework — KISS) |
| Geração de imagens | Google Imagen 4 (`imagen-4.0-generate-001` via REST) |
| Task tracking | ClickUp API v2 (REST) — sem MCP em produção (MCP é só pro Claude no dev) |
| Notificações | Gmail SMTP + App Password |
| Deploy | VPS Hostinger + systemd |
| Knowledge base | Obsidian (markdown + canvas) + JSON registries |
| Versionamento | Git (5 branches: main, fase4, fase5, fase6, refac/n8n-removal) |

---

## Estrutura do repositório

```
.aiox-core/             AIOX framework (constitution, agents, tasks, workflows, templates)
.claude/                Claude Code config
  ├── CLAUDE.md         Instruções de projeto (carregadas em toda sessão)
  ├── rules/            8 rule files (agent-authority, story-lifecycle, etc.)
  ├── hooks/            PreToolUse hooks (enforce git push authority + synapse engine)
  ├── agents/           10 aiox-* agents
  └── skills/           Custom skills

Cerebelo/               Knowledge base (Obsidian vault)
  └── _Sistema/         Registries operacionais
      ├── agents-registry.json   62 agentes catalogados
      ├── fatos.json             Log de fatos empíricos (~17 fatos)
      ├── timeline.json          Eventos cronológicos por fase
      ├── clickup-schema.md      Schema dos custom fields ClickUp
      └── audit-squads-*.md      Auditorias periódicas

docs/setup/             Guias de setup (Gemini/Imagen, ClickUp, Polling VPS, Email)

squads/                 8 squads × ~8 agentes
  ├── _templates/       4 templates base (director, orchestrator, qa, agent-l2)
  ├── kll-marketing/
  ├── kll-diagnostico/
  ├── kll-gestao/
  ├── kll-juridico/     (regulated)
  ├── kll-contabil/     (regulated)
  ├── kll-tributario/   (regulated + sandbox)
  ├── kll-ia/
  └── kll-rpa/

tools/polling/          Python daemon
  ├── run.py            Loop principal
  ├── config.py         Env vars + defaults
  ├── state.py          Persistência de estado
  ├── clickup_client.py Cliente HTTP da API ClickUp
  ├── dispatcher.py     Routing 3-step (route → receive-demand → run-squad)
  ├── email_sender.py   SMTP wrapper para Hermes
  └── templates/        HTML email templates

.env.example            Template de configuração (cópia para .env local)
```

---

## Princípios operacionais

### Princípio P6 — Smoke test antes de commit, não depois
Toda mudança que toca API externa (Imagen, ClickUp, SMTP) passa por smoke test antes de commit. Descoberta empírica é mais barata em arquivo isolado do que em commit revertido.

### Princípio P3 — Humano é o gate final
Nenhuma peça vai pro cliente sem aprovação humana no ClickUp. O sistema **propõe**; o humano **dispõe**.

### Constitution Article II — Agent Authority
`git push`, `gh pr create/merge` e gestão de MCP são **exclusivos** de `@devops`. Hook em `.claude/hooks/enforce-git-push-authority.cjs` bloqueia qualquer outro agente, mesmo o `@kll-master`. Single source of truth para operações remotas.

### Decision Hierarchy — REUSE > ADAPT > CREATE
Antes de criar novo template, agente ou tarefa: consulta registry (`agents-registry.json`), avalia adaptação (≤30% de mudança, sem quebrar consumers), só então cria com justificativa em changelog.

### Fallback Strict — sem hardcoded
Se cliente não onboardado, o sistema **aborta com erro claro**. Nunca usa fallback genérico de marca. Princípio nascido da Fase 5: brand é dado, não default.

---

## Estado atual

- ✅ **7 fases completas** (Fase 1 - 7)
- ✅ **62 agentes** catalogados e refinados
- ✅ **Daemon em produção** rodando em VPS Hostinger via systemd
- ✅ **~17 fatos empíricos** registrados com fontes e timestamps
- ✅ **5 branches** ativas (main + 4 feature branches)
- ⏳ **Próximas fases:** integração WhatsApp Business API, dashboard de métricas, multi-tenancy

---

## Sobre este showcase

Este repositório é o **showcase público** do Esquadrão KLL.

A operação real roda a partir de um **repositório privado** com:
- Dados completos de clientes (briefings, brand standards, campanhas, peças finais)
- Estado operacional do daemon (state.json, heartbeat.json, logs)
- Histórico de entregas e métricas

O **framework, código do daemon, definições de agentes, templates, registries e padrões arquiteturais** mostrados aqui são os mesmos da operação privada — sanitizados de dados de clientes específicos.

**O que este showcase demonstra:**
- Como orquestrar 62 agentes IA com governance formal (Constitution + Agent Authority)
- Como construir um polling daemon Python production-ready (whitelist, heartbeat, systemd)
- Como integrar geração de imagens (Imagen 4) com brand dinâmica por cliente
- Como tratar squads regulados (compliance OAB, disclaimers, sandboxes)
- Como manter rastreabilidade total via registries JSON versionados

---

## Tech debt & lições aprendidas

Ver [`Cerebelo/_Sistema/fatos.json`](Cerebelo/_Sistema/fatos.json) e [`Cerebelo/_Sistema/Aprendizados.md`](Cerebelo/_Sistema/Aprendizados.md) para o log completo.

Destaques:
- **fato-008:** primeiro teste E2E pré-systemd descobriu bug crítico de timeout do dispatcher — daemon assume task stuck após `2× SQUAD_TIMEOUT_SECONDS`
- **fato-013:** Imagen 4 não suporta aspect ratio `4:5` (HTTP 400) — suportados: `1:1`, `9:16`, `16:9`, `4:3`, `3:4`. Carrossel Instagram virou 3:4 com crop final humano (1080×1440 → 1080×1350)
- **fato-014:** isolar hex em block dedicado **não impede** Imagen 4 de renderizar como texto. Solução: remover hex do prompt, usar descritores semânticos
- **fato-015 candidato:** email automático **nunca** diz "aprovado" — sempre "revisar". Humano mantém autoridade de decisão final

---

## License

MIT — ver [LICENSE](LICENSE).

---

> **Esquadrão KLL** — operação consultiva orientada por IA, com humanos onde importa.
