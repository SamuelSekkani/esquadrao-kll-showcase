---
type: tool-spec
tool: imagen-client
versao: 1.1.0
provider: Google Gemini API (Imagen 4)
auth: api-key (header x-goog-api-key)
consumido_por:
  - mkt-art-director
data: 2026-05-19
fase: 5
status: spec-ativa
---

# imagen-client — Tool Spec (REST API)

> Contrato do client usado pelo `@mkt-art-director` para gerar imagens estáticas via **Google Imagen 4** (Gemini API REST). Este documento é **lido pelo agente em runtime** — não é código executável. O agente executa as requisições via `Bash` tool (`curl`) ou via fetch nativo do runtime.

> ⚠️ **Imagen 3 foi descontinuado pelo Google em 2026-05.** Esta spec foi migrada para `imagen-4.0-generate-001` em 2026-05-19. Mudanças críticas vs v1.0:
> - Modelo: `imagen-3.0-generate-002` → `imagen-4.0-generate-001`
> - Auth: query string `?key=` → header `x-goog-api-key`
> - `safetyFilterLevel` REMOVIDO do body (não aceito mais)
>
> Ver `fato-010` em `Cerebelo/_Sistema/fatos.json` pra contexto da migração.

## Provider

- **Modelo:** `imagen-4.0-generate-001` (recomendado MVP)
- **API:** Google Gemini API (REST)
- **Tipo de auth:** API key via **header** (`GEMINI_API_KEY` em `.env`)

## Endpoint

```text
POST https://generativelanguage.googleapis.com/v1beta/models/imagen-4.0-generate-001:predict
```

**Headers:**

```text
Content-Type: application/json
x-goog-api-key: ${GEMINI_API_KEY}
```

> 🚨 **Mudança crítica vs Imagen 3:** a key vai no header `x-goog-api-key`, NÃO em query string `?key=`. Tentativas de usar query string com a v4 retornam 401/400.

## Input schema

```json
{
  "instances": [
    {
      "prompt": "<prompt completo em inglês, gerado a partir de imagen-prompt-template.md>"
    }
  ],
  "parameters": {
    "sampleCount": 1,
    "aspectRatio": "1:1",
    "personGeneration": "allow_adult"
  }
}
```

### Campos obrigatórios

| Campo | Tipo | Valores aceitos | Default usado pelo agente |
|---|---|---|---|
| `instances[].prompt` | string | Texto em inglês (PT-BR aceito mas qualidade cai) | — (sempre vem do template) |
| `parameters.sampleCount` | int | 1–4 | `1` (uma imagem por slide; reduz custo) |
| `parameters.aspectRatio` | string | `"1:1"`, `"9:16"`, `"16:9"`, `"3:4"`, `"4:3"` | `"1:1"` (carrossel IG padrão) |
| `parameters.personGeneration` | string | `"dont_allow"`, `"allow_adult"`, `"allow_all"` | `"allow_adult"` |

> ⚠️ `safetyFilterLevel` **NÃO** é mais aceito em Imagen 4. Se enviado, retorna 400 INVALID_ARGUMENT. Safety é gerenciado server-side pela API.

### Sobre aspect ratio 4:5 (Instagram carrossel)

⚠️ **Imagen 4 NÃO suporta nativamente `4:5`.** O agente deve usar uma das estratégias abaixo:

1. **Default MVP:** gerar em `"1:1"` (1024x1024). É o padrão histórico de carrossel IG e funciona em todas as composições. **Recomendado pra Fase 5.**
2. **Quando o conceito visual exige mais altura:** gerar em `"3:4"` (768x1024) e — pós-geração — recortar/letterboxar pra `4:5` (864x1080). Pós-processamento fora do escopo desta tool spec.

### Style reference / image-to-image

Imagen 4 via Gemini API **NÃO suporta** `styleReference` ou `referenceImage` no endpoint `:predict` atual. Style consistency entre slides deve ser garantida pelo **prompt template** (mesmas keywords de paleta, composição, mood). Esse campo do schema original foi **removido** desta spec por incompatibilidade comprovada da API.

## Output schema

```json
{
  "predictions": [
    {
      "bytesBase64Encoded": "<imagem PNG em base64>",
      "mimeType": "image/png"
    }
  ]
}
```

### Pós-processamento esperado

1. Decodificar `bytesBase64Encoded` → arquivo binário PNG.
2. Salvar em `clientes/{cliente}/marketing/{YYYY-MM}/{c-id}/images/slide-{NN}.png`.
3. Calcular SHA-256 do prompt e salvar em `slides-manifest.md` (para cache).

## Exemplo de chamada (referência — agente executa via `Bash` tool)

```bash
curl -s "https://generativelanguage.googleapis.com/v1beta/models/imagen-4.0-generate-001:predict" \
  -H "Content-Type: application/json" \
  -H "x-goog-api-key: ${GEMINI_API_KEY}" \
  -d '{
    "instances": [{"prompt": "Minimalist editorial composition, deep ink #0E1714 background, accent verde-noite #1E3A31, paper #F2EEE4 negative space, classic editorial magazine feel, no people, no rendered text, photorealistic studio lighting, soft shadow, institutional sober mood"}],
    "parameters": {"sampleCount": 1, "aspectRatio": "1:1", "personGeneration": "dont_allow"}
  }' \
  -o response.json
```

### Extração e gravação do PNG (PowerShell — host Windows do humano)

```powershell
$response = Get-Content response.json | ConvertFrom-Json
$bytes = [Convert]::FromBase64String($response.predictions[0].bytesBase64Encoded)
[IO.File]::WriteAllBytes("clientes/{cliente}/marketing/2026-05/c01-xxx/images/slide-01.png", $bytes)
```

### Extração e gravação do PNG (Bash — fallback)

```bash
jq -r '.predictions[0].bytesBase64Encoded' response.json | base64 -d > slide-01.png
```

## Custos

| Modelo | Custo por imagem | Carrossel (10 slides) | 32 carrosséis |
|---|---|---|---|
| `imagen-4.0-generate-001` | ~$0.040 | ~$0.40 | ~$12.80 |

> Referência oficial: https://ai.google.dev/pricing (verificar antes de aprovação de orçamento — preços podem ter mudado).

## Erros conhecidos

| HTTP | Causa provável | Tratamento |
|---|---|---|
| `400 INVALID_ARGUMENT` | `aspectRatio` fora dos 5 valores aceitos, ou `safetyFilterLevel` enviado (não aceito v4) | Validar input ANTES de enviar; cair pra `1:1` se ambíguo; remover `safetyFilterLevel` se presente |
| `400 SAFETY` | Prompt acionou filtro de segurança server-side | Logar prompt + categoria + reescrever via template removendo termos ambíguos |
| `401 UNAUTHENTICATED` | `GEMINI_API_KEY` ausente/inválida OU enviada via query string em vez de header | Conferir que está no header `x-goog-api-key`. Se persiste, regenerar key em https://aistudio.google.com/apikey |
| `403 BILLING_DISABLED` | Billing não ativo no projeto GCP | Abortar; humano ativa billing |
| `404 NOT_FOUND` | Modelo errado (ex.: ainda usando `imagen-3.0-generate-002` deprecated) | Confirmar modelo é `imagen-4.0-generate-001` |
| `429 RESOURCE_EXHAUSTED` | Rate limit (60 req/min por projeto default) | Backoff exponencial; máx 3 tentativas com sleep 5s/10s/20s |
| `500` / `503` | Falha transiente da API | Retry uma vez com sleep 5s; se persistir, logar e seguir pro próximo slide |

## Idempotência / cache

`@mkt-art-director` MANTÉM o controle de cache. Antes de chamar a API:

1. Calcular `sha256(prompt + aspectRatio + sampleCount + model)`.
2. Buscar entrada com mesmo hash em `slides-manifest.md` da peça atual.
3. **Se existe e arquivo `images/slide-{NN}.png` está presente:** pular geração; reusar.
4. **Se não existe:** chamar API; salvar PNG; registrar hash + prompt + path no manifest.

Cache é **por peça** (não global) — facilita auditoria e isolamento por cliente.

## Logging

Toda chamada (gerada ou cacheada) deve gerar entrada em:

```text
Cerebelo/04-Logs-Agentes/{YYYY-MM-DD}/mkt-art-director-{task-id}.md
```

Schema D (append-only). Campos mínimos:
- `slide_id`, `prompt_hash`, `cache_hit` (bool), `aspect_ratio`, `cost_estimated_usd`, `response_status`, `image_path`.

## Versionamento

| Versão | Data | Mudanças |
|---|---|---|
| 1.0.0 | 2026-05-19 | Spec inicial. Imagen 3 (`imagen-3.0-generate-002`) via Gemini API REST. `styleReference` removido por incompatibilidade. `4:5` documentado como não-nativo. |
| 1.1.0 | 2026-05-19 | **Migração Imagen 3 → 4.** Modelo `imagen-4.0-generate-001`. Auth via header `x-goog-api-key` (não mais query string). `safetyFilterLevel` removido do body (não aceito v4). Validado empiricamente pelo Leonardo via smoke test. Ver fato-010. |
