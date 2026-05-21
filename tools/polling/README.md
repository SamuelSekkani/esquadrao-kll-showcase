# tools/polling — Esquadrão KLL Polling Daemon (Fase 6 + Fase 7)

> Daemon Python rodando na VPS Hostinger. A cada 5 minutos, varre as 8 lists do Folder Squads no ClickUp procurando tasks em `aguardando triagem`. Quando encontra: claim → dispatcher 3-step (kll-master → dir-{area} → squad-orchestrator) → email humano quando chega em `aguardando aprovação`.

## Princípio operacional crítico (fato-015-candidato)

Pipeline é **produtividade assistida**, não publicação autônoma. Emails dizem "**REVISAR**", não "APROVADO". Variance inerente do modelo (~20-25%) torna o gate humano obrigatório — não fricção, é design.

## Setup VPS

Ver: [`docs/setup/configurar-polling-vps.md`](../../docs/setup/configurar-polling-vps.md)

## Comandos operacionais (na VPS, após setup)

```bash
# Status
sudo systemctl status esquadrao-kll-polling

# Logs
sudo journalctl -u esquadrao-kll-polling -f
tail -f /opt/esquadrao-kll/Cerebelo/04-Logs-Agentes/polling-$(date +%Y-%m-%d).log

# Pausar (sem matar o processo)
echo "pause-reason: investigando bug X" > /opt/esquadrao-kll/tools/polling/paused

# Retomar
> /opt/esquadrao-kll/tools/polling/paused   # esvazia o arquivo

# Restart
sudo systemctl restart esquadrao-kll-polling

# Stop / Start
sudo systemctl stop esquadrao-kll-polling
sudo systemctl start esquadrao-kll-polling
```

## Killswitch

Arquivo `tools/polling/paused`:
- **vazio** = daemon roda normalmente
- **com conteúdo** = daemon entra em sleep loop, sem despachar

O arquivo é versionado no git (vazio), mas o `.gitignore` impede que o **conteúdo** local (quando você escrever o motivo da pausa na VPS) vá pro repo.

## Squad maturity (em SQUAD_LISTS no config.py)

| Squad | Maturidade | Comportamento |
|---|---|---|
| kll-marketing | VALIDADO_E2E | Processa normalmente; email com selo "validado" |
| kll-diagnostico, kll-juridico, kll-contabil, kll-tributario, kll-ia | NAO_VALIDADO | Processa; email com warning "atenção redobrada" |
| kll-gestao | BLOCKED_LGPD | **NÃO processa** — gap LGPD documentado |
| kll-rpa | BLOCKED_N8N | **NÃO processa** — legacy n8n (fato-001) |

## Rate limits

- 20 tasks/hora globais
- 5 tasks/hora por cliente (proteção budget P9)

## Whitelist 48h

Nas primeiras 48h após start do daemon, **apenas tasks criadas por `dev.grupokll@gmail.com`** são processadas. Outras são logadas e ignoradas. Após 48h, qualquer creator passa.

## Arquitetura

```
ClickUp REST API (fato-008: acentuação preservada)
        ↓ poll a cada 5min
    run.py (loop)
        ↓ por list (8) → por task em "aguardando triagem"
    state.claim_task(task_id)   # mutex + TTL
        ↓ subprocess.run(["claude", "-p", "@kll-master *route ..."])
    dispatcher.dispatch_task(task_id, squad)
        ↓ 3 steps sequenciais (route → receive-demand → run-squad)
    email_sender.send_aguardando_aprovacao(...)   # via Hermes (@comm-gmail)
        ↓
    humano revisa + decide publicação
```
