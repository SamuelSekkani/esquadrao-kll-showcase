# =============================================================================
# generate-images.ps1 — Canonical Imagen 4 batch driver (Squad kll-marketing)
# =============================================================================
# Versão: v1.1.0 (Pré-Fase 6 amendment — 2026-05-19)
#
# Driver canônico de chamadas Imagen 4 pro pipeline kll-marketing. Cada peça
# (carrossel) tem uma instância deste script copiada pra
# `clientes/{slug}/marketing/{YYYY-MM}/{c-id}/generate-images.ps1` com o array
# `$slides` preenchido pelo @mkt-art-director (template v3.1).
#
# Mudanças v1.1.0 (após smoke test empírico do v3.0):
#   - Aspect ratio default = "3:4" (era "4:5" — fato-013: API só aceita
#     1:1, 9:16, 16:9, 4:3, 3:4. "4:5" retornava HTTP 400.)
#   - ABORT-if-hex guard: se prompt contém caractere '#' ou sequência
#     hex sem '#', script ABORTA antes de chamar API (fato-014).
#   - Validação de aspectRatio: lista de valores permitidos enforced.
#
# Uso:
#   - Instanciar copia deste arquivo em clientes/{slug}/marketing/{YYYY-MM}/{c-id}/
#   - Preencher variáveis de contexto + array $slides (4 blocos por slide)
#   - Executar via PowerShell na raiz do repo
# =============================================================================

param(
    [string]$EnvFile = "$PSScriptRoot\.env",
    [string]$OutDir = ".",
    [string]$ResultsJson = ".\generation-results.json",
    [string]$DefaultAspectRatio = "3:4",
    [string]$Model = "imagen-4.0-generate-001",
    [string]$SlidesJson = $null
)

# Aspect ratios suportados pela API Imagen 4 (fato-013, validado 2026-05-19)
$ALLOWED_ASPECT_RATIOS = @("1:1", "9:16", "16:9", "4:3", "3:4")

if ($DefaultAspectRatio -notin $ALLOWED_ASPECT_RATIOS) {
    Write-Host "FAIL_ASPECT: '$DefaultAspectRatio' não suportado. Imagen 4 aceita apenas: $($ALLOWED_ASPECT_RATIOS -join ', ') (fato-013)"
    exit 1
}

$ErrorActionPreference = "Continue"

# -----------------------------------------------------------------------------
# 1. Load API key
# -----------------------------------------------------------------------------
if (-not (Test-Path $EnvFile)) {
    Write-Host "FAIL_ENV: $EnvFile não encontrado"
    exit 1
}
$apiKey = (Get-Content $EnvFile | Select-String "^GEMINI_API_KEY=").ToString().Split("=", 2)[1].Trim()
if (-not $apiKey) {
    Write-Host "FAIL_KEY: GEMINI_API_KEY ausente em $EnvFile"
    exit 1
}
Write-Host "KEY_LOADED (length=$($apiKey.Length))"

$endpoint = "https://generativelanguage.googleapis.com/v1beta/models/${Model}:predict"
Write-Host "ENDPOINT: $endpoint"
Write-Host "DEFAULT_ASPECT_RATIO: $DefaultAspectRatio"

# -----------------------------------------------------------------------------
# 2. Load slides
# -----------------------------------------------------------------------------
# Se $SlidesJson foi passado, carrega o array de slides desse arquivo JSON.
# Caso contrário, espera-se que o script seja editado in-place com $slides
# definido após este bloco (instâncias por peça fazem isso).
# -----------------------------------------------------------------------------
$slides = @()
if ($SlidesJson -and (Test-Path $SlidesJson)) {
    $slides = Get-Content $SlidesJson -Raw -Encoding UTF8 | ConvertFrom-Json
    Write-Host "SLIDES_LOADED: $($slides.Count) slides de $SlidesJson"
} else {
    Write-Host "SLIDES_INLINE: array `$slides deve ser preenchido pelo @mkt-art-director nesta instância."
}

# Garantir OutDir
if (-not (Test-Path $OutDir)) {
    New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
}

# -----------------------------------------------------------------------------
# 3. Generation loop
# -----------------------------------------------------------------------------
$results = @()
$totalCost = 0.0

foreach ($slide in $slides) {
    $n = $slide.n
    $nn = "{0:D2}" -f $n
    $funcao = $slide.funcao

    # ---- Compose prompt v3.0 (4 blocks) ----
    # Cada slide entrega 4 blocos pré-validados (whitelist) pelo art-director.
    $paletteBlock = $slide.paletteBlock
    $compositionBlock = $slide.compositionBlock
    $conceptBlock = $slide.conceptBlock
    $excludeBlock = $slide.excludeBlock

    $prompt = "$paletteBlock`n`n$compositionBlock`n`n$conceptBlock`n`n$excludeBlock"

    # ---- ABORT-if-hex guard (fato-014) ----
    # Imagen 4 renderiza hex codes como texto mesmo confinados a Block 1.
    # Template v3.1 exige zero hex no prompt. Esta guarda é última-linha-de-defesa.
    if ($prompt -match '#[0-9A-Fa-f]{3,8}') {
        Write-Host "ABORT slide-$nn: prompt contém hex code ($($Matches[0])) — viola fato-014 (zero-hex prompt). Agente deve traduzir hex em natural language semantic descriptor antes de submeter."
        $results += [PSCustomObject]@{
            n            = $nn
            funcao       = $funcao
            image_path   = $null
            prompt_hash  = $null
            aspect_ratio = $null
            cache_hit    = $false
            custo        = 0.0
            status       = "abort_hex_in_prompt"
            bytes        = 0
            prompt       = $prompt
            fail_reason  = "hex_code_in_prompt_violates_fato_014"
        }
        continue
    }
    # Também bloqueia sequências hex sem '#' (ex: '1E3A31' isolado), 6 chars exatos hex em fronteira de palavra
    if ($prompt -match '\b[0-9A-Fa-f]{6}\b') {
        $match = $Matches[0]
        # Heurística: ignorar palavras inglesas legítimas de 6 chars com letras a-f
        # (raras, mas possíveis). Restringir match a strings com pelo menos 1 dígito.
        if ($match -match '\d') {
            Write-Host "ABORT slide-$nn: prompt contém código alfanumérico tipo hex sem '#' ($match) — viola fato-014. Traduzir em natural language."
            $results += [PSCustomObject]@{
                n            = $nn
                funcao       = $funcao
                image_path   = $null
                prompt_hash  = $null
                aspect_ratio = $null
                cache_hit    = $false
                custo        = 0.0
                status       = "abort_hex_no_hash_in_prompt"
                bytes        = 0
                prompt       = $prompt
                fail_reason  = "hex_like_string_violates_fato_014"
            }
            continue
        }
    }

    # ---- Aspect ratio per-slide override + validação ----
    $aspectRatio = if ($slide.aspectRatio) { $slide.aspectRatio } else { $DefaultAspectRatio }
    if ($aspectRatio -notin $ALLOWED_ASPECT_RATIOS) {
        Write-Host "ABORT slide-$nn: aspectRatio '$aspectRatio' não suportado pela API Imagen 4. Suportados: $($ALLOWED_ASPECT_RATIOS -join ', ') (fato-013)"
        $results += [PSCustomObject]@{
            n            = $nn
            funcao       = $funcao
            image_path   = $null
            prompt_hash  = $null
            aspect_ratio = $aspectRatio
            cache_hit    = $false
            custo        = 0.0
            status       = "abort_invalid_aspect_ratio"
            bytes        = 0
            prompt       = $prompt
            fail_reason  = "aspect_ratio_not_in_allowlist_fato_013"
        }
        continue
    }

    # ---- Hash for idempotency ----
    $hashInput = "$prompt|$aspectRatio|1|$Model"
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $hashBytes = $sha.ComputeHash([System.Text.Encoding]::UTF8.GetBytes($hashInput))
    $hashHex = ($hashBytes | ForEach-Object { $_.ToString("x2") }) -join ""
    $sha.Dispose()

    Write-Host ""
    Write-Host "=== Slide $nn ($funcao) ==="
    Write-Host "Prompt length: $($prompt.Length) chars"
    Write-Host "Aspect ratio: $aspectRatio"
    Write-Host "Hash: $hashHex"

    # ---- Build request body ----
    $body = @{
        instances  = @(@{ prompt = $prompt })
        parameters = @{
            sampleCount      = 1
            aspectRatio      = $aspectRatio
            personGeneration = "dont_allow"
        }
    } | ConvertTo-Json -Depth 5 -Compress

    $outPath = Join-Path $OutDir "slide-$nn.png"
    $maxRetries = 3
    $attempt = 0
    $success = $false
    $failReason = $null

    while ($attempt -lt $maxRetries -and -not $success) {
        $attempt++
        try {
            $resp = Invoke-RestMethod -Method POST `
                -Uri $endpoint `
                -Headers @{
                "Content-Type"   = "application/json"
                "x-goog-api-key" = $apiKey
            } `
                -Body $body `
                -TimeoutSec 180

            if ($resp.predictions -and $resp.predictions[0].bytesBase64Encoded) {
                $bytes = [Convert]::FromBase64String($resp.predictions[0].bytesBase64Encoded)
                [IO.File]::WriteAllBytes($outPath, $bytes)
                Write-Host "OK slide-$nn ($($bytes.Length) bytes) attempt=$attempt aspect=$aspectRatio"
                $success = $true
                $totalCost += 0.04
                $results += [PSCustomObject]@{
                    n            = $nn
                    funcao       = $funcao
                    image_path   = "slide-$nn.png"
                    prompt_hash  = $hashHex
                    aspect_ratio = $aspectRatio
                    cache_hit    = $false
                    custo        = 0.04
                    status       = "ok"
                    bytes        = $bytes.Length
                    prompt       = $prompt
                    fail_reason  = $null
                }
            }
            else {
                $failReason = "no_image_in_response"
                Write-Host "FAIL slide-$nn no image in response (attempt=$attempt)"
                Write-Host ($resp | ConvertTo-Json -Depth 5 -Compress)
                break
            }
        }
        catch {
            $errMsg = $_.Exception.Message
            $statusCode = $null
            if ($_.Exception.Response) {
                try { $statusCode = [int]$_.Exception.Response.StatusCode } catch {}
            }
            Write-Host "ERROR slide-$nn attempt=$attempt status=$statusCode msg=$errMsg"

            if ($_.Exception.Response) {
                try {
                    $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
                    $errBody = $reader.ReadToEnd()
                    Write-Host "Response body: $errBody"
                    $reader.Close()
                }
                catch {}
            }

            if ($statusCode -eq 401) {
                Write-Host "HTTP 401 — aborting all slides"
                $failReason = "http_401_unauthorized"
                break
            }
            elseif ($statusCode -eq 403) {
                Write-Host "HTTP 403 — billing/permission issue, aborting"
                $failReason = "http_403_billing"
                break
            }
            elseif ($statusCode -eq 404) {
                Write-Host "HTTP 404 — model not found"
                $failReason = "http_404_model"
                break
            }
            elseif ($statusCode -eq 429) {
                $backoff = @(5, 10, 20)[$attempt - 1]
                Write-Host "HTTP 429 — backoff ${backoff}s"
                Start-Sleep -Seconds $backoff
                continue
            }
            elseif ($statusCode -eq 400) {
                $failReason = "http_400_safety_or_bad_request"
                if ($attempt -ge 2) { break }
                continue
            }
            else {
                $failReason = "http_${statusCode}_$errMsg"
                if ($attempt -ge $maxRetries) { break }
                Start-Sleep -Seconds 3
            }
        }
    }

    if (-not $success) {
        Write-Host "FINAL FAIL slide-$nn reason=$failReason"
        $results += [PSCustomObject]@{
            n            = $nn
            funcao       = $funcao
            image_path   = $null
            prompt_hash  = $hashHex
            aspect_ratio = $aspectRatio
            cache_hit    = $false
            custo        = 0.0
            status       = "fail"
            bytes        = 0
            prompt       = $prompt
            fail_reason  = $failReason
        }
        if ($failReason -in @("http_401_unauthorized", "http_403_billing", "http_404_model")) {
            Write-Host "HARD ABORT — auth/billing/model failure"
            break
        }
    }
}

# -----------------------------------------------------------------------------
# 4. Persist results
# -----------------------------------------------------------------------------
$results | ConvertTo-Json -Depth 5 | Set-Content -Path $ResultsJson -Encoding UTF8
Write-Host ""
Write-Host "=== SUMMARY ==="
$okCount = ($results | Where-Object { $_.status -eq "ok" }).Count
$failCount = ($results | Where-Object { $_.status -eq "fail" }).Count
Write-Host "OK: $okCount / Fail: $failCount / Total cost: $($totalCost.ToString('0.00')) USD"
Write-Host "Results JSON: $ResultsJson"
