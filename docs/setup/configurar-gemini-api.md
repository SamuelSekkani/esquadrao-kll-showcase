---
type: guia-setup
nome: "Configurar Google Gemini API + Imagen 4 pro Esquadrão KLL"
versao: "1.1.0"
data: 2026-05-19
audiencia: Leonardo (operador humano)
fase: 5
tags:
  - setup
  - gemini
  - imagen
  - imagen-4
  - google-cloud
  - kll-marketing
---

# Configurar Google Gemini API + Imagen 4 pro Esquadrão KLL

> Passo a passo prático pro humano habilitar o pipeline de geração de imagens do squad `kll-marketing`. Após esses passos, o `@mkt-art-director` (wave 3) consegue chamar a API e gerar PNGs reais.

> ⚠️ **Imagen 3 foi descontinuado pelo Google em 2026-05.** Use **Imagen 4** (`imagen-4.0-generate-001`). Auth mudou: a key vai em **header** `x-goog-api-key`, não mais em query string `?key=`. `safetyFilterLevel` foi removido do body. Ver `fato-010` em `Cerebelo/_Sistema/fatos.json`.

## Pré-requisitos do humano

- Conta Google com acesso ao **Google Cloud Console** (https://console.cloud.google.com).
- Cartão de crédito vinculado ao projeto GCP — a Imagen 3 é **paga** (não roda no tier gratuito).
- Permissão de Owner ou Billing Admin no projeto que você vai usar.

---

## Passo 1 — Confirmar o projeto Google Cloud

1. Acesse https://console.cloud.google.com.
2. No seletor de projeto (topo), confirme qual projeto vai hospedar o billing do Esquadrão KLL.
3. Anote o **Project ID** (ex.: `kll-esquadrao-prod`). Será útil em logs.

## Passo 2 — Confirmar/ativar billing

1. Menu lateral → **Billing**.
2. Garanta que o projeto está vinculado a uma **billing account ativa**.
3. Se ainda não está: clique em "Link a billing account" e siga o fluxo. Sem isso, as chamadas à API retornam HTTP 403 `BILLING_DISABLED`.

## Passo 3 — Ativar as APIs necessárias

1. Menu lateral → **APIs & Services → Library**.
2. Procure por **"Generative Language API"** → clique → **Enable**.
3. (Opcional, recomendado pra futuro) Procure também **"Vertex AI API"** → **Enable** — útil se algum dia migramos pra Vertex.

> A Imagen 4 via Gemini API usa **Generative Language API**. Vertex AI é uma rota alternativa que não usamos no MVP.

## Passo 4 — Gerar a API key

1. Acesse https://aistudio.google.com/apikey (Google AI Studio, atalho oficial).
2. Clique em **Create API key**.
3. Selecione o projeto GCP que você confirmou no Passo 1.
4. Copie a key gerada — começa com `AIza...` e tem ~39 caracteres.

> 🚨 **A key é como uma senha.** Não compartilhe, não comite no git, não cole em comentário público de issue/Slack.

## Passo 5 — Colocar a key no `.env` (local — NÃO no `.env.example`)

No diretório raiz do projeto:

```bash
# Abrir o .env real (NÃO o .env.example)
notepad .env
```

Procure a seção comentada:

```bash
# --------------------------------------------
# Image Generation (Fase 5 — kll-marketing)
# --------------------------------------------

# Imagen 4 API key from Google Cloud (Gemini API REST)
# Auth: header x-goog-api-key (NÃO mais query string ?key=)
GEMINI_API_KEY=
```

Cole a key depois do `=`:

```bash
GEMINI_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
```

Salve e feche.

> `.env` está no `.gitignore` — não vai pro repo. `.env.example` (que VAI pro repo) tem `GEMINI_API_KEY=` em branco como referência.

## Passo 6 — Validar a configuração

No PowerShell (ou Bash) na raiz do projeto:

```powershell
# Validar que a key foi carregada
$env:GEMINI_API_KEY = (Get-Content .env | Select-String "^GEMINI_API_KEY=").ToString().Split("=")[1]
"Key carregada: $($env:GEMINI_API_KEY.Substring(0,6))... ($($env:GEMINI_API_KEY.Length) chars)"
```

Esperado:
```text
Key carregada: AIzaSy... (39 chars)
```

## Passo 7 — Teste smoke (1 imagem, ~$0.04) — Imagen 4

> Esse é o **primeiro teste real** da integração. Vai cobrar ~$0.04 USD na billing account. Use o prompt mínimo abaixo. **NÃO rode antes de validar com o Leonardo** se for produção.

> ⚠️ **Mudanças vs Imagen 3:**
> - Modelo: `imagen-4.0-generate-001` (não mais `imagen-3.0-generate-002`)
> - Auth: **header** `x-goog-api-key` (não mais `?key=` em query string)
> - Body **sem** `safetyFilterLevel` (não é mais aceito)

```powershell
$body = @{
  instances = @(
    @{ prompt = "Minimalist corporate design, surgical-precise composition, premium institutional feel, deep navy blue background, turquoise accent, no people, no text, abstract geometric pattern" }
  )
  parameters = @{
    sampleCount = 1
    aspectRatio = "1:1"
    personGeneration = "dont_allow"
  }
} | ConvertTo-Json -Depth 5

$resp = Invoke-RestMethod -Method POST `
  -Uri "https://generativelanguage.googleapis.com/v1beta/models/imagen-4.0-generate-001:predict" `
  -Headers @{
    "Content-Type" = "application/json"
    "x-goog-api-key" = "$($env:GEMINI_API_KEY)"
  } `
  -Body $body

# Salvar PNG
$bytes = [Convert]::FromBase64String($resp.predictions[0].bytesBase64Encoded)
[IO.File]::WriteAllBytes("$PWD\smoke-test-imagen.png", $bytes)
"PNG salvo em: $PWD\smoke-test-imagen.png ($($bytes.Length) bytes)"
```

### Equivalente em Bash (fallback / Linux / WSL)

```bash
curl -s "https://generativelanguage.googleapis.com/v1beta/models/imagen-4.0-generate-001:predict" \
  -H "Content-Type: application/json" \
  -H "x-goog-api-key: ${GEMINI_API_KEY}" \
  -d '{
    "instances": [{"prompt": "Minimalist corporate design, surgical-precise composition, premium institutional feel, deep navy blue background, turquoise accent, no people, no text, abstract geometric pattern"}],
    "parameters": {"sampleCount": 1, "aspectRatio": "1:1", "personGeneration": "dont_allow"}
  }' \
  -o response.json

jq -r '.predictions[0].bytesBase64Encoded' response.json | base64 -d > smoke-test-imagen.png
```

Esperado:
- Arquivo `smoke-test-imagen.png` criado (algo entre 500KB e 2MB).
- Cobrança de ~$0.04 USD na billing account em até 24h.

Se o comando falhar, ver tabela de erros em `squads/kll-marketing/tools/imagen-client.md → §Erros conhecidos`.

## Passo 8 — Atualizar o option_id `Arte` no ClickUp

Esse é um passo manual obrigatório pro pipeline Fase 5 funcionar 100%:

1. No ClickUp, navegue até o Space **Esquadrão KLL Operação** → Folder **Squads**.
2. Edite o custom field `Etapa a Refazer` (ID `608a1dc2-4578-4d9a-95ef-9a441a6ac4ed`).
3. Adicione uma nova opção chamada exatamente **`Arte`**.
4. Anote o `option_id` retornado.
5. Atualize manualmente em:
   - `squads/kll-marketing/agents/squad-orchestrator.md → §Resume map` (substituir `*(option_id a criar — pendente)*` pelo ID real).
   - `Cerebelo/_Sistema/clickup-schema.md → custom_fields.etapa_a_refazer.options` (adicionar o novo).

> A MCP do ClickUp **não** expõe endpoint pra criar option em dropdown — fato-005 documenta. Criação manual UI é obrigatória.

---

## Checklist de habilitação (resumo executável)

Antes de re-disparar `@kll-master *route` em qualquer task de marketing com peça visual:

- [ ] Projeto GCP confirmado com billing ativo.
- [ ] Generative Language API ativada.
- [ ] API key criada via AI Studio.
- [ ] `GEMINI_API_KEY` colada em `.env` local (não no `.env.example`).
- [ ] Smoke test passou (1 imagem gerada com sucesso, ~$0.04 cobrados).
- [ ] Option `Arte` criada manualmente no campo `Etapa a Refazer` do ClickUp.
- [ ] `clickup-schema.md` e `squad-orchestrator.md` atualizados com o `option_id` real.

---

## Custos esperados

| Cenário | Custo estimado USD | Custo R$ (câmbio 5.50) |
|---|---|---|
| 1 imagem (smoke test) | $0.04 | R$ 0.22 |
| 1 carrossel (10 slides) | $0.40 | R$ 2.20 |
| Campanha 60 dias (32 carrosséis) | $12.80 | R$ 70.40 |

> Imagem regenerada por cache hit é **grátis** (não chama API). Re-rodar a wave 3 de uma peça aprovada custa $0.

## Limites operacionais

| Limite | Valor default | Onde aumentar |
|---|---|---|
| Requests/min por projeto | 60 | Quota Generative Language API no Console |
| Imagens simultâneas (sampleCount) | 1–4 | Hard limit do modelo |
| Prompt máximo | ~480 tokens | Hard limit do modelo — truncamento silencioso |

Pro MVP (32 carrosséis × 10 slides = 320 imagens), distribua a geração: rodando os 32 carrosséis numa única sessão = ~320 requests sequenciais ao longo de algumas horas, dentro de quota.

## Troubleshooting

### "HTTP 401 UNAUTHENTICATED"
Causas comuns (Imagen 4):
- Key inválida ou expirada → regerar via AI Studio (Passo 4).
- **Key enviada em query string `?key=`** → Imagen 4 exige header `x-goog-api-key`. Conferir headers.
- Espaços ou aspas no `.env`.

### "HTTP 403 BILLING_DISABLED"
Billing não ativo no projeto. Reativar via Console → Billing.

### "HTTP 404 NOT_FOUND"
Provavelmente usando modelo deprecated (`imagen-3.0-generate-002`). Imagen 3 foi descontinuado em 2026-05. Trocar pra `imagen-4.0-generate-001`.

### "HTTP 400 INVALID_ARGUMENT — aspectRatio"
Você passou `4:5`. Imagen 4 não suporta. Use `1:1` (decisão MVP) e recorte fora do pipeline.

### "HTTP 400 INVALID_ARGUMENT — safetyFilterLevel"
`safetyFilterLevel` foi removido em Imagen 4. Tirar o campo do body. Safety é server-side agora.

### "HTTP 400 SAFETY"
Prompt acionou filtro server-side. Reescrever removendo termos ambíguos.

### "HTTP 429 RESOURCE_EXHAUSTED"
Rate limit. Aguardar 60s. Se persistir, subir cota via Console.

### A imagem volta deformada/desalinhada da marca
Não é bug — é prompt. Itera o Bloco 5 (visual concept) no `imagen-prompt-template.md`. Conferir também se o brand carregado no PRE-FLIGHT do `@mkt-art-director` corresponde ao cliente correto (vide v2.1).

---

## Referências

- **Tool spec do client:** `squads/kll-marketing/tools/imagen-client.md`
- **Template de prompt KLL:** `squads/kll-marketing/tools/imagen-prompt-template.md`
- **Agente que consome:** `squads/kll-marketing/agents/mkt-art-director.md` v2.0
- **Pricing oficial Google:** https://ai.google.dev/pricing
- **Console GCP:** https://console.cloud.google.com
- **AI Studio (gerar key):** https://aistudio.google.com/apikey

---

## Histórico

- v1.0.0 — 2026-05-19 (Fase 5) — Guia inicial. Cobre setup completo até primeiro smoke test. Imagen 3.
- v1.1.0 — 2026-05-19 (Fase 5+) — **Migração Imagen 3 → Imagen 4.** Modelo `imagen-4.0-generate-001`. Auth via header `x-goog-api-key`. Remoção de `safetyFilterLevel` do body. Validado empiricamente pelo Leonardo via smoke test. Ver `fato-010`.
