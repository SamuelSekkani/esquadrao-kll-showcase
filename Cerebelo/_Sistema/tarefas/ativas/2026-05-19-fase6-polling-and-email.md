---
type: tarefa
nome: "Fase 6 + Fase 7 — Polling VPS + Email Hermes"
status: em_execucao
data_abertura: 2026-05-19
owner: "@humano + sessão IA"
fase: 6+7
branch: fase6/polling-and-email
tags:
  - fase-6
  - fase-7
  - polling
  - vps
  - hostinger
  - smtp
  - gmail
  - hermes
  - comm-gmail
---

# Fase 6 + Fase 7 — Polling VPS + Email Hermes

## Origem

Pré-Fase 6 fechada (2026-05-21). Audit dos 8 squads (`Cerebelo/_Sistema/audit-squads-2026-05-21.md`) consolidou estado pré-polling. fato-015-candidato + Aprendizados.md cristalizam: squad é produtividade assistida, gate humano obrigatório. Esta fase implementa polling + email **respeitando esses limites**.

## Decisões congeladas (não pedir confirmação)

### Polling
- VPS: Hostinger (systemd service)
- Frequência: 300s (5min)
- Lists: TODAS as 8 do Folder Squads `901318254254`
- Mutex: portalocker (Windows + Linux compatible)
- TTL running: 2× SQUAD_TIMEOUT_SECONDS (1h anti-deadlock)
- Killswitch: arquivo `tools/polling/paused` (presença + conteúdo não-vazio pausa)
- Rate limit global: 20 tasks/hora
- Rate limit per-cliente: 5 tasks/hora (proteção budget)
- Heartbeat diário + alerta se silêncio > 24h
- Whitelist creator email primeiras 48h após start: `["dev.grupokll@gmail.com"]`
- Logs: `Cerebelo/04-Logs-Agentes/{YYYY-MM-DD}/{task_id}-{step}.log`

### Email (Fase 7)
- Stack: SMTP simples (smtplib + Gmail App Password)
- Formato: HTML com cards visuais (zero imagem inline)
- Trigger: aguardando aprovação + erros + heartbeat silêncio
- Destinatário: `dev.grupokll@gmail.com`
- Subject: `[Esquadrão KLL] {Cliente} — {Squad} — {Status}`

### Agente
- `@comm-gmail` (L5 Comunicação)
- Codename: **Hermes**
- Sem allowlist por squad (todos os 8 podem disparar)

### Princípios reforçados
- P6 + fato-008: smoke test antes de deploy
- fato-015-candidato: email diz "REVISAR" não "APROVADO"
- Squad maturity tag em emails (kll-marketing = VALIDADO E2E; demais = NÃO-VALIDADO ou BLOCKED)

## Estrutura entregue

```
tools/polling/
├── __init__.py
├── run.py                       # daemon principal
├── config.py                    # SQUAD_LISTS + maturity + constantes
├── clickup_client.py            # REST API (não MCP)
├── dispatcher.py                # subprocess claude -p (3 steps)
├── email_sender.py              # SMTP wrapper
├── state.py                     # mutex portalocker + TTL
├── heartbeat.py                 # daily + silence detection
├── requirements.txt
├── README.md
├── paused                       # killswitch (gitignored)
└── templates/
    ├── email-aguardando-aprovacao.html
    ├── email-erro.html
    └── email-heartbeat-silencio.html

.claude/agents/
└── comm-gmail.md                # Hermes (L5)

docs/setup/
└── configurar-polling-vps.md    # 10 passos VPS

Cerebelo/_Sistema/
├── fatos.json                   # +fato-016, fato-017
├── timeline.json                # +evento Fase 6+7
└── agents-registry.json         # 61 → 62 agentes
```

## Commits atômicos planejados

1. `[fase6] (1/6)` infrastructure: dirs + .env.example + .gitignore + reqs + paused
2. `[fase6] (2/6)` state.py + clickup_client.py + dispatcher.py + config.py
3. `[fase6] (3/6)` run.py daemon + heartbeat + rate limits
4. `[fase7] (4/6)` email_sender.py + 3 HTML templates
5. `[fase7] (5/6)` @comm-gmail agent (Hermes)
6. `[fase6+7] (6/6)` docs/setup/configurar-polling-vps.md + registries (fato-016, fato-017, timeline, agents-registry)

## NÃO fazer nesta sessão

- ❌ NÃO executar o polling
- ❌ NÃO criar task de teste no ClickUp
- ❌ NÃO instalar nada na VPS (humano faz seguindo o guia)
- ❌ NÃO mergear branch na main
- ❌ NÃO alterar squads/* (Fase 6+7 toca apenas tools/, .claude/agents/, docs/, Cerebelo/_Sistema/)

## Próxima sessão (após esta)

Humano executa `docs/setup/configurar-polling-vps.md` na VPS Hostinger. Primeira validação: criar 1 task ClickUp na list kll-marketing, observar daemon detectar → dispatcher rodar → email chegar. Se OK → merge da branch. Se fail → diagnóstico via journalctl.
