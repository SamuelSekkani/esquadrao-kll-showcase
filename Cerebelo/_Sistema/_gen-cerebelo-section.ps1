$ErrorActionPreference = "Stop"
$squadsRoot = "C:\Users\Samukinha\Desktop\Esquadrão KLL\squads"

function Get-FrontmatterValue {
  param([string]$Content, [string]$Key)
  # Pega bloco --- ... ---
  if ($Content -match '(?s)^---\s*\r?\n(.*?)\r?\n---') {
    $fm = $matches[1]
    $pattern = '(?m)^' + [regex]::Escape($Key) + '\s*:\s*(.+?)\s*$'
    if ($fm -match $pattern) {
      return $matches[1].Trim().Trim('"').Trim("'")
    }
  }
  return $null
}

function Build-CerebeloSection {
  param([string]$Squad, [string]$Handle)
  return @"

## Integração com Cerebelo (Obsidian)

Você opera em conjunto com o **Cerebelo** — o vault Obsidian que é a memória persistente do Esquadrão KLL. Sempre que executar uma task:

1. **Antes:** receba o pacote de contexto carregado pelo ``@mem-context-loader`` a partir de ``Cerebelo/01-Clientes/{cliente}/CLIENTE.md``. Nunca leia diretamente — o loader filtra por ``cliente_id`` e injeta apenas as seções necessárias (``tom_voz``, ``publico_alvo``, ``restricoes``, etc.).
2. **Durante:** use ``obsidian:obsidian-markdown`` para criar/atualizar a nota da task em ``Cerebelo/02-Squads/$Squad/Tasks/{task-id}.md`` com **Schema A** completo (ver ``Cerebelo/_Sistema/Schemas/schema-task.md``). Todo wikilink é obrigatório — texto plano quebra os Bases.
3. **Outputs intermediários:** salve em ``Cerebelo/01-Clientes/{cliente}/0X-{area}/{nome-do-artefato}.md`` com wikilink reverso para a task. Use ``obsidian:obsidian-markdown`` para frontmatter, callouts (``> [!warning]``, ``> [!success]``) e embeds (``![[CLIENTE#tom_voz]]``).
4. **Após:** registre log em ``Cerebelo/04-Logs-Agentes/{YYYY-MM-DD}/$Handle-{task-id}.md`` (**Schema D**). Logs são **append-only** — nunca edite após emitir.
5. **Aprendizado:** se identificou padrão útil, crie nota em ``Cerebelo/03-Conhecimento/Aprendizados/{YYYY-MM-DD}-{slug}.md`` (**Schema E**) linkando seu agente em ``aplicar_em:``.

### Regras invioláveis

- **Isolamento absoluto de cliente:** nunca escreva fora de ``01-Clientes/{cliente_ativo}/``. Cross-tenant leak é risco crítico R-001.
- **Properties válidas:** toda nota tem frontmatter contra schema. Sem schema = bloqueio do QA.
- **Comandos CLI vs. escrita manual:** prefira ``cerebelo:nova-task`` / ``cerebelo:registrar-log`` quando disponível (via @kll-master no ClickUp (MCP)). Escrita manual via skill ``obsidian:obsidian-markdown`` é fallback.
- **PII:** logs e notas não contêm CPF/CNPJ/dados financeiros em texto livre — apenas wikilinks (``[[CLIENTE#cnpj]]``).

Referência completa: ``Cerebelo/_Sistema/Comandos-CLI.md``.
"@
}

$markerHeader = "## Integração com Cerebelo (Obsidian)"
$dependsHeader = "## Dependências"

$results = @()
$agentFiles = Get-ChildItem -Path $squadsRoot -Recurse -Filter *.md | Where-Object { $_.FullName -match '\\agents\\' }

foreach ($f in $agentFiles) {
  $content = [System.IO.File]::ReadAllText($f.FullName, [System.Text.UTF8Encoding]::new($false))
  $agent = Get-FrontmatterValue -Content $content -Key "agent"
  $squad = Get-FrontmatterValue -Content $content -Key "squad"

  if (-not $agent -or -not $squad) {
    $results += [PSCustomObject]@{ file=$f.Name; status="SKIP-NO-FM"; agent=$agent; squad=$squad }
    continue
  }

  if ($content.Contains($markerHeader)) {
    $results += [PSCustomObject]@{ file=$f.Name; status="ALREADY"; agent=$agent; squad=$squad }
    continue
  }

  $section = Build-CerebeloSection -Squad $squad -Handle $agent

  if ($content.Contains($dependsHeader)) {
    # Inserir antes de ## Dependências
    $newContent = $content -replace [regex]::Escape($dependsHeader), ($section.TrimEnd() + "`n`n" + $dependsHeader)
  } else {
    # Anexar ao final
    $newContent = $content.TrimEnd() + "`n" + $section + "`n"
  }

  [System.IO.File]::WriteAllText($f.FullName, $newContent, [System.Text.UTF8Encoding]::new($false))
  $results += [PSCustomObject]@{ file=$f.Name; status="UPDATED"; agent=$agent; squad=$squad }
}

$results | Format-Table -AutoSize
Write-Output ""
Write-Output ("Total: " + $results.Count)
Write-Output ("Updated: " + ($results | Where-Object { $_.status -eq "UPDATED" }).Count)
Write-Output ("Already had section: " + ($results | Where-Object { $_.status -eq "ALREADY" }).Count)
Write-Output ("Skipped (no FM): " + ($results | Where-Object { $_.status -eq "SKIP-NO-FM" }).Count)
