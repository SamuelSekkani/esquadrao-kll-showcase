---
type: setup-guide
nome: "Configurar polling daemon na VPS Hostinger"
versao: "1.0.0"
data: 2026-05-19
fase: 6+7
escopo: VPS Hostinger (Ubuntu 22.04 LTS recomendado)
tags:
  - setup
  - vps
  - hostinger
  - polling
  - systemd
  - smtp
  - gmail
---

# 🚀 Configurar polling daemon na VPS Hostinger — guia 10 passos

> Daemon Python que detecta tasks novas no ClickUp a cada 5min, dispara o squad correspondente via `claude -p`, e envia email pro humano (`dev.grupokll@gmail.com`) quando a peça chega em `aguardando aprovação`.
>
> Tempo estimado: 25-40 min (sendo 10 min de Gmail App Password setup + 15 min do resto).

---

## Pré-requisitos

- ✅ VPS Hostinger Ubuntu 22.04+ com acesso root via SSH
- ✅ Repo `Esquadrão KLL` push'ado pra um remote git acessível (GitHub, GitLab, etc)
- ✅ Conta Gmail `dev.grupokll@gmail.com` com **2FA ativo** (obrigatório para App Password)
- ✅ ClickUp API token pessoal (`pk_...`) — Settings → Apps → API Token
- ✅ Anthropic API key OU Claude Max subscription com `claude login` ativo
- ✅ GEMINI_API_KEY (pro squad kll-marketing usar Imagen 4)

---

## Passo 1 — SSH na VPS + atualizar sistema

```bash
# Do seu Windows local
ssh root@<IP-DA-VPS>

# Na VPS
apt update && apt upgrade -y
apt install -y git curl build-essential software-properties-common ca-certificates
```

---

## Passo 2 — Instalar Python 3.11

```bash
add-apt-repository -y ppa:deadsnakes/ppa
apt update
apt install -y python3.11 python3.11-venv python3.11-dev python3-pip
python3.11 --version
# Deve mostrar: Python 3.11.x
```

---

## Passo 3 — Clonar repositório

```bash
mkdir -p /opt
cd /opt
git clone <URL-DO-REMOTE> esquadrao-kll
cd esquadrao-kll
git checkout fase6/polling-and-email
git branch --show-current
# Deve mostrar: fase6/polling-and-email
```

---

## Passo 4 — Criar virtualenv + instalar deps

```bash
cd /opt/esquadrao-kll/tools/polling
python3.11 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
# requests, python-dotenv, portalocker

# Verificar instalação
python -c "import requests, dotenv, portalocker; print('deps OK')"
```

---

## Passo 5 — Instalar Claude CLI

Opção A (recomendada — Claude Max subscription):

```bash
# Instalar o CLI globalmente
curl -fsSL https://claude.ai/install.sh | bash

# Login OAuth interativo (usa browser do seu desktop — você vai colar a URL)
claude login
# Siga o flow, autorize a app. Token salvo em ~/.claude/
claude --version
```

Opção B (Anthropic API key direta):

```bash
# Instalar CLI
curl -fsSL https://claude.ai/install.sh | bash

# Configurar via env var (alternativa ao OAuth)
echo 'export ANTHROPIC_API_KEY="sk-ant-..."' >> ~/.bashrc
source ~/.bashrc
claude --version
```

**Importante:** o systemd service vai herdar `~/.claude/` do usuário que rodar — recomendo criar um usuário `kll` e rodar como ele (mais seguro que root).

---

## Passo 6 — Configurar `.env`

Copiar o `.env.example` raiz pra `.env` real e preencher:

```bash
cd /opt/esquadrao-kll
cp .env.example .env
nano .env
```

Variáveis a preencher (mínimo necessário pra Fase 6+7):

```bash
# Fase 5 (Imagen pro kll-marketing)
GEMINI_API_KEY=AIzaSy...

# Fase 6 (polling)
CLICKUP_API_TOKEN=pk_XXXXXXXX
POLLING_FREQUENCY_SECONDS=300
SQUAD_TIMEOUT_SECONDS=1800

# Fase 7 (email — preencher após Passo 7)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=dev.grupokll@gmail.com
SMTP_APP_PASSWORD=xxxx_xxxx_xxxx_xxxx
EMAIL_TO=dev.grupokll@gmail.com
```

Salvar (Ctrl+O, Enter, Ctrl+X).

```bash
# Verificar permissão (só dono deve ler)
chmod 600 .env
ls -la .env
# Deve mostrar: -rw------- 1 root root ... .env
```

---

## Passo 7 — Gerar Gmail App Password

1. Abra https://myaccount.google.com/security
2. Confirme que **"Verificação em duas etapas"** está **ATIVA** (sem isso não dá pra gerar App Password)
3. Vá pra https://myaccount.google.com/apppasswords
4. Digite "Esquadrao KLL VPS" como nome do app
5. Clique **"Criar"**
6. **Copie a senha de 16 caracteres** mostrada (formato: `abcd efgh ijkl mnop`)
7. Cole no `.env` no campo `SMTP_APP_PASSWORD` — **com ou sem espaços (Gmail aceita ambos)**

```bash
nano /opt/esquadrao-kll/.env
# Preencha SMTP_APP_PASSWORD=xxxx_xxxx_xxxx_xxxx
chmod 600 /opt/esquadrao-kll/.env
```

⚠️ **Esta senha NUNCA aparece duas vezes.** Se perder, gera outra.

---

## Passo 8 — Smoke test do daemon (manual, sem systemd ainda)

Antes de criar o systemd service, **rode o daemon manualmente** uma vez pra ver se tudo está OK:

```bash
cd /opt/esquadrao-kll
source tools/polling/.venv/bin/activate
python tools/polling/run.py
```

Você deve ver:

```
2026-05-19 14:23:01 [INFO] polling.run: ======================================================================
2026-05-19 14:23:01 [INFO] polling.run: Esquadrão KLL Polling — start
2026-05-19 14:23:01 [INFO] polling.run: Lists ativas (não-BLOCKED): 6
2026-05-19 14:23:01 [INFO] polling.run: Frequência: 300s | Whitelist 48h: ['dev.grupokll@gmail.com']
2026-05-19 14:23:01 [INFO] polling.run: ======================================================================
2026-05-19 14:23:02 [INFO] polling.run: Loop done. Processed: 0. Sleeping 300s.
```

**Não há tasks pra processar — comportamento correto.** Pare com `Ctrl+C` (graceful shutdown).

⚠️ **Se algo falhar aqui — PARE e diagnostique.** Não siga pro systemd até este smoke passar.

Causas comuns de fail:
- `CLICKUP_API_TOKEN não definido` → preencher `.env`
- `ImportError: portalocker` → re-ativar venv (`source tools/polling/.venv/bin/activate`)
- `claude: command not found` → completar Passo 5

---

## Passo 9 — Criar systemd service

Criar o arquivo de serviço:

```bash
sudo nano /etc/systemd/system/esquadrao-kll-polling.service
```

Cole **exatamente** este conteúdo (ajuste `User=root` se criou outro usuário):

```ini
[Unit]
Description=Esquadrão KLL Polling Daemon (Fase 6+7)
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/esquadrao-kll
Environment="PATH=/opt/esquadrao-kll/tools/polling/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
ExecStart=/opt/esquadrao-kll/tools/polling/.venv/bin/python /opt/esquadrao-kll/tools/polling/run.py
Restart=on-failure
RestartSec=30
StandardOutput=journal
StandardError=journal
KillSignal=SIGTERM
TimeoutStopSec=120

[Install]
WantedBy=multi-user.target
```

Habilitar + iniciar:

```bash
sudo systemctl daemon-reload
sudo systemctl enable esquadrao-kll-polling
sudo systemctl start esquadrao-kll-polling
sudo systemctl status esquadrao-kll-polling
# Deve mostrar: active (running)
```

---

## Passo 10 — Validar primeiro polling cycle real

### 10.1 Acompanhar logs em tempo real

```bash
# Terminal 1 — journalctl
sudo journalctl -u esquadrao-kll-polling -f

# Terminal 2 — log file
tail -f /opt/esquadrao-kll/Cerebelo/04-Logs-Agentes/polling-$(date +%Y-%m-%d).log
```

### 10.2 Criar 1 task de teste no ClickUp

Crie **manualmente no ClickUp** uma task na list `kll-marketing` (ID `901327244882`):

- Nome: "TESTE smoke polling — descartar"
- Status: `aguardando triagem`
- Custom field `Cliente`: `M. Ferreira Advogados`
- Custom field `Tipo de Demanda`: `Carrossel Instagram`
- Creator: `dev.grupokll@gmail.com` (você)

### 10.3 Aguardar 5 minutos + observar

Nos logs do Terminal 1 você deve ver:

```
[INFO] [kll-marketing] 1 task(s) em 'aguardando triagem'
[INFO] [TASK_ID] dispatching → kll-marketing (cliente='M. Ferreira Advogados', maturity=VALIDADO_E2E)
[INFO] [TASK_ID] step=route cmd=@kll-master *route TASK_ID
...
```

### 10.4 Receber email

Em até ~30 minutos (3 steps × 10min cada), você deve receber email em `dev.grupokll@gmail.com` com:

- Subject: `[Esquadrão KLL] M. Ferreira Advogados — kll-marketing — revisar`
- Card verde `✅ Squad validado em E2E real`
- Botão `Abrir no ClickUp`

### 10.5 Critério de sucesso

- ✅ journalctl mostra os 3 steps completados
- ✅ Status da task ClickUp mudou para `aguardando aprovação`
- ✅ Email chegou no inbox
- ✅ Estado state.json registrou `emails_sent: ["aguardando_aprovacao"]`

Se OK → **merge da branch `fase6/polling-and-email` na main**.

Se fail → diagnóstico via comandos abaixo.

---

## Comandos operacionais

### Status + restart

```bash
sudo systemctl status esquadrao-kll-polling
sudo systemctl restart esquadrao-kll-polling
sudo systemctl stop esquadrao-kll-polling
sudo systemctl start esquadrao-kll-polling
```

### Logs

```bash
# Live tail
sudo journalctl -u esquadrao-kll-polling -f

# Últimas 200 linhas
sudo journalctl -u esquadrao-kll-polling -n 200

# Última hora
sudo journalctl -u esquadrao-kll-polling --since '1 hour ago'

# Log files do projeto
tail -f /opt/esquadrao-kll/Cerebelo/04-Logs-Agentes/polling-$(date +%Y-%m-%d).log
ls -la /opt/esquadrao-kll/Cerebelo/04-Logs-Agentes/$(date +%Y-%m-%d)/
```

### Pausar (sem matar o processo)

```bash
# Escreva o motivo no arquivo paused (presença + conteúdo não-vazio = pausa)
echo "pause-reason: investigando bug XYZ — $(date)" > /opt/esquadrao-kll/tools/polling/paused

# Verificar
cat /opt/esquadrao-kll/tools/polling/paused
# journalctl vai mostrar "KILLSWITCH ativo ... sleeping" a cada 5min
```

### Retomar

```bash
# Esvaziar o arquivo (mantém ele presente, mas content-empty = não pausa)
> /opt/esquadrao-kll/tools/polling/paused
```

### Reset state (apaga histórico — usar com cuidado)

```bash
# Para o daemon, apaga state, reinicia
sudo systemctl stop esquadrao-kll-polling
rm /opt/esquadrao-kll/tools/polling/state.json
rm /opt/esquadrao-kll/tools/polling/heartbeat.json
sudo systemctl start esquadrao-kll-polling
```

⚠️ Reset apaga `emails_sent` — daemon vai re-emailar tasks já notificadas. Faça apenas em ambiente limpo.

---

## Troubleshooting

### "claude: command not found" nos logs do dispatcher

```bash
# Verificar onde o claude está instalado
which claude || ls -la /root/.claude/bin/

# Adicionar ao PATH do service (editar Environment=PATH no systemd file)
sudo nano /etc/systemd/system/esquadrao-kll-polling.service
# Adicionar diretório ao PATH=
sudo systemctl daemon-reload
sudo systemctl restart esquadrao-kll-polling
```

### "SMTP_APP_PASSWORD vazio" nos logs

```bash
# Verificar .env
cat /opt/esquadrao-kll/.env | grep SMTP_APP_PASSWORD
# Se vazio, preencher (passo 7) e restart
sudo systemctl restart esquadrao-kll-polling
```

### "535 5.7.8 Username and Password not accepted"

App Password expirou ou foi revogado. Gerar nova em https://myaccount.google.com/apppasswords e atualizar `.env`.

### "503 Service Temporarily Unavailable" da ClickUp API

Rate limit do ClickUp atingido (raro em 5min/loop). Aguardar 15min. Se persistir, aumentar `POLLING_FREQUENCY_SECONDS` em `.env`.

### Daemon não detecta tasks novas

```bash
# Verificar whitelist 48h ainda ativa
# Logs vão mostrar: "skipped: creator '...' não na whitelist 48h"

# Verificar maturity do squad da list
# Logs vão mostrar squads BLOCKED_* sendo pulados (kll-gestao, kll-rpa)

# Verificar killswitch
cat /opt/esquadrao-kll/tools/polling/paused
# Se tiver conteúdo, esvaziar: > /opt/esquadrao-kll/tools/polling/paused
```

### Email "Polling em silêncio há Xh"

Provável causa: daemon parado ou killswitch ativo. Verificar:

```bash
sudo systemctl status esquadrao-kll-polling
cat /opt/esquadrao-kll/tools/polling/paused
sudo journalctl -u esquadrao-kll-polling --since '1 day ago' | tail -50
```

---

## Princípios reforçados nesta arquitetura

| Princípio | Como é respeitado |
|---|---|
| **P3 (gate humano)** | Email sempre diz "revisar", nunca "aprovado". Squads regulados nunca auto-publicam. |
| **P4 (isolamento cliente)** | Rate limit per-cliente 5/h. Daemon não cruza dados entre clientes. |
| **P5 (disclaimer regulado)** | Email com warning destacado para jurídico/contábil/tributário. |
| **P6 (sem invenção)** | Smoke test obrigatório (Passo 8) antes de systemd. |
| **P9 (orçamento per cliente)** | Rate limit 5/h por cliente protege budget. |
| **P10 (reversibilidade)** | Killswitch + state.json restorável + logs append-only. |
| **fato-008** | Validação empírica > inferência — humano valida primeiro cycle real. |
| **fato-015-candidato** | Email educativo sobre variance ~20-25% — squad é produtividade assistida. |

---

## Pós-merge — próximas sessões

- ✅ Squad pioneer (kll-marketing) processando tasks reais
- ⏳ Próximo: refinar dir/orchestrator/qa de kll-diagnostico (passa de NAO_VALIDADO → VALIDADO_E2E)
- ⏳ Depois: kll-juridico + kll-contabil (regulados — criar CRITICAL_RULE_OAB_205 + CRITICAL_RULE_CRC análogos ao mkt-art-director v3.1)
- ⏳ Depois: decisão sobre kll-gestao (BLOCKED_LGPD — adicionar disclaimer LGPD) e kll-rpa (BLOCKED_N8N — migrar pro @kll-master ou tratar como exceção legada)
