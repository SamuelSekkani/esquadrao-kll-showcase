$ErrorActionPreference = "Stop"
$root = "C:\Users\Samukinha\Desktop\Esquadrão KLL\Cerebelo"
$canvasDir = Join-Path $root "06-Canvas"

function NewId([string]$prefix, [int]$n) {
  # 16-char hex: prefix (2 chars) + zero-padded counter
  return ($prefix + ("{0:x14}" -f [int64]$n))
}

function Write-Json {
  param([string]$Path, $Obj)
  $json = $Obj | ConvertTo-Json -Depth 10 -Compress:$false
  [System.IO.File]::WriteAllText($Path, $json, [System.Text.UTF8Encoding]::new($false))
}

# ============================================================
# CANVAS 1 — Arquitetura 6 Camadas
# ============================================================
$squads = @(
  @{ id="kll-marketing"; nome="Marketing"; emoji="📣"; cor="#E0A928"; dir="dir-marketing"; qa="qa-marketing" },
  @{ id="kll-diagnostico"; nome="Diagnóstico"; emoji="🩺"; cor="#708090"; dir="dir-diagnostico"; qa="qa-diagnostico" },
  @{ id="kll-gestao"; nome="Gestão"; emoji="🏛️"; cor="#5B4FCF"; dir="dir-gestao"; qa="qa-gestao" },
  @{ id="kll-juridico"; nome="Jurídico"; emoji="⚖️"; cor="#3D4452"; dir="dir-juridico"; qa="qa-juridico" },
  @{ id="kll-contabil"; nome="Contábil"; emoji="🧾"; cor="#1A6B4A"; dir="dir-contabil"; qa="qa-contabil" },
  @{ id="kll-tributario"; nome="Tributário"; emoji="🏦"; cor="#1A6B4A"; dir="dir-tributario"; qa="qa-tributario" },
  @{ id="kll-ia"; nome="IA"; emoji="🧠"; cor="#00C8A0"; dir="dir-ia"; qa="qa-ia" },
  @{ id="kll-rpa"; nome="RPA"; emoji="⚙️"; cor="#6B5B95"; dir="dir-rpa"; qa="qa-rpa" }
)

$nodes = New-Object System.Collections.ArrayList
$edges = New-Object System.Collections.ArrayList
$counter = 0
function Next { $script:counter++; return $script:counter }

# Group L0
$gL0 = NewId "a1" (Next)
[void]$nodes.Add(@{ id=$gL0; type="group"; x=-1500; y=0; width=3200; height=300; label="L0 — Master / Orchestrator"; color="6" })
$nL0 = NewId "a1" (Next)
[void]$nodes.Add(@{ id=$nL0; type="text"; x=-100; y=100; width=400; height=140; text="# 🎯 ``@kll-master`` `n`nReceiver de tasks do ClickUp.`nRoteia para o squad correto."; color="6" })

# Group L1 (8 directors)
$gL1 = NewId "a2" (Next)
[void]$nodes.Add(@{ id=$gL1; type="group"; x=-1500; y=400; width=3200; height=320; label="L1 — Diretores de Squad"; color="5" })
$dirNodes = @{}
$x = -1400; $y = 500
for ($i = 0; $i -lt $squads.Count; $i++) {
  $s = $squads[$i]
  $nid = NewId "a2" (Next)
  $dirNodes[$s.id] = $nid
  [void]$nodes.Add(@{
    id=$nid; type="file"; x=$x; y=$y; width=380; height=200;
    file="02-Squads/$($s.id)/Agentes/$($s.dir).md";
    color=$s.cor
  })
  $x += 400
}

# Group L2 (8 squad clusters)
$gL2 = NewId "a3" (Next)
[void]$nodes.Add(@{ id=$gL2; type="group"; x=-1500; y=820; width=3200; height=320; label="L2 — Execução Especialista (36 agentes)"; color="4" })
$squadNodes = @{}
$x = -1400; $y = 920
for ($i = 0; $i -lt $squads.Count; $i++) {
  $s = $squads[$i]
  $nid = NewId "a3" (Next)
  $squadNodes[$s.id] = $nid
  [void]$nodes.Add(@{
    id=$nid; type="file"; x=$x; y=$y; width=380; height=200;
    file="02-Squads/$($s.id)/README.md";
    color=$s.cor
  })
  $x += 400
}

# Group L3 (8 QAs)
$gL3 = NewId "a4" (Next)
[void]$nodes.Add(@{ id=$gL3; type="group"; x=-1500; y=1240; width=3200; height=320; label="L3 — QA por Squad"; color="3" })
$qaNodes = @{}
$x = -1400; $y = 1340
for ($i = 0; $i -lt $squads.Count; $i++) {
  $s = $squads[$i]
  $nid = NewId "a4" (Next)
  $qaNodes[$s.id] = $nid
  [void]$nodes.Add(@{
    id=$nid; type="file"; x=$x; y=$y; width=380; height=200;
    file="02-Squads/$($s.id)/Agentes/$($s.qa).md";
    color=$s.cor
  })
  $x += 400
}

# Gate Humano (transitional text)
$gateNode = NewId "a5" (Next)
[void]$nodes.Add(@{ id=$gateNode; type="text"; x=-150; y=1660; width=500; height=120; text="## 🚦 GATE HUMANO`n`n**Leonardo aprova** no ClickUp antes de qualquer entrega seguir."; color="1" })

# Group L4
$gL4 = NewId "a6" (Next)
[void]$nodes.Add(@{ id=$gL4; type="group"; x=-1500; y=1860; width=3200; height=260; label="L4 — Memória / Contexto"; color="2" })
$nL4 = NewId "a6" (Next)
[void]$nodes.Add(@{ id=$nL4; type="text"; x=-100; y=1940; width=400; height=140; text="# 🧠 ``@mem-context-loader```n`nCarrega pacote de contexto do cliente ativo a partir de ``01-Clientes/{cliente}/CLIENTE.md``."; color="2" })

# Group L5
$gL5 = NewId "a7" (Next)
[void]$nodes.Add(@{ id=$gL5; type="group"; x=-1500; y=2200; width=3200; height=260; label="L5 — Comunicação / Saída"; color="6" })
$commHandles = @("@comm-drive","@comm-gmail","@comm-telegram")
$x = -600
$commNodes = @()
foreach ($c in $commHandles) {
  $nid = NewId "a7" (Next)
  $commNodes += $nid
  [void]$nodes.Add(@{
    id=$nid; type="text"; x=$x; y=2280; width=320; height=140;
    text="# ``$c```n`nEntrega final ao cliente."; color="#D94A30"
  })
  $x += 360
}

# Edges: L0 → L1, L1 → L2, L2 → L3, L3 → Gate, Gate → L5
foreach ($s in $squads) {
  [void]$edges.Add(@{ id=(NewId "e1" (Next)); fromNode=$nL0; fromSide="bottom"; toNode=$dirNodes[$s.id]; toSide="top"; toEnd="arrow" })
  [void]$edges.Add(@{ id=(NewId "e2" (Next)); fromNode=$dirNodes[$s.id]; fromSide="bottom"; toNode=$squadNodes[$s.id]; toSide="top"; toEnd="arrow" })
  [void]$edges.Add(@{ id=(NewId "e3" (Next)); fromNode=$squadNodes[$s.id]; fromSide="bottom"; toNode=$qaNodes[$s.id]; toSide="top"; toEnd="arrow" })
  [void]$edges.Add(@{ id=(NewId "e4" (Next)); fromNode=$qaNodes[$s.id]; fromSide="bottom"; toNode=$gateNode; toSide="top"; toEnd="arrow"; color="1" })
}
foreach ($cn in $commNodes) {
  [void]$edges.Add(@{ id=(NewId "e5" (Next)); fromNode=$gateNode; fromSide="bottom"; toNode=$cn; toSide="top"; toEnd="arrow" })
}
# L4 connects to L1 (provides context)
foreach ($s in $squads) {
  [void]$edges.Add(@{ id=(NewId "e6" (Next)); fromNode=$nL4; toNode=$dirNodes[$s.id]; toEnd="arrow"; color="2"; label="contexto" })
}

Write-Json -Path (Join-Path $canvasDir "Arquitetura-6-Camadas.canvas") -Obj @{ nodes=$nodes.ToArray(); edges=$edges.ToArray() }

# ============================================================
# CANVAS 2 — Fluxo Operacional Padrão (happy path)
# ============================================================
$nodes2 = New-Object System.Collections.ArrayList
$edges2 = New-Object System.Collections.ArrayList
$c2 = 0
function Next2 { $script:c2++; return $script:c2 }

$steps = @(
  @{ label="1. Entrada ClickUp"; desc="Cliente cria task no ClickUp do espaço dele. Status: ``backlog``."; color="3" },
  @{ label="2. ``@kll-master`` recebe"; desc="L0 lê task via MCP ClickUp, identifica squad correto pelo ``tipo_demanda``."; color="6" },
  @{ label="3. Roteamento → L1"; desc="Master delega para diretor do squad. Status: ``em-execucao``."; color="5" },
  @{ label="4. ``@mem-context-loader`` carrega"; desc="L4 lê ``01-Clientes/{cliente}/CLIENTE.md`` e injeta no prompt do diretor."; color="2" },
  @{ label="5. L1 quebra em subtasks"; desc="Diretor decompõe e atribui cada subtask ao especialista L2 correto."; color="5" },
  @{ label="6. L2 executa"; desc="Especialista cria nota da task em ``02-Squads/.../Tasks/`` e registra log em ``04-Logs-Agentes/``."; color="4" },
  @{ label="7. ``@qa-{squad}`` revisa"; desc="L3 aplica checklist. Aprova ou retorna ao L2. Status: ``qa``."; color="3" },
  @{ label="8. Gate humano"; desc="Leonardo aprova no ClickUp. Status: ``aprovado``."; color="1" },
  @{ label="9. L5 entrega"; desc="``@comm-drive`` ou ``@comm-gmail`` envia ao cliente. Status: ``entregue``."; color="6" }
)

$x = -1500; $y = 0; $w = 480; $h = 240
$stepNodes = @()
for ($i = 0; $i -lt $steps.Count; $i++) {
  $st = $steps[$i]
  $nid = NewId "f1" (Next2)
  $stepNodes += $nid
  [void]$nodes2.Add(@{
    id=$nid; type="text"; x=$x; y=$y; width=$w; height=$h;
    text="## $($st.label)`n`n$($st.desc)";
    color=$st.color
  })
  $x += 540
  if (($i + 1) % 5 -eq 0) { $x = -1500; $y += 320 }
}
for ($i = 0; $i -lt ($stepNodes.Count - 1); $i++) {
  [void]$edges2.Add(@{
    id=(NewId "f2" (Next2));
    fromNode=$stepNodes[$i]; fromSide="right";
    toNode=$stepNodes[$i+1]; toSide="left";
    toEnd="arrow"
  })
}

Write-Json -Path (Join-Path $canvasDir "Fluxo-Operacional-Padrao.canvas") -Obj @{ nodes=$nodes2.ToArray(); edges=$edges2.ToArray() }

# ============================================================
# CANVAS 3 — Onboarding Cliente
# ============================================================
$nodes3 = New-Object System.Collections.ArrayList
$edges3 = New-Object System.Collections.ArrayList
$c3 = 0
function Next3 { $script:c3++; return $script:c3 }

$obSteps = @(
  @{ label="1. Contrato assinado"; desc="Cliente assina contrato com KLL. PDF salvo em GDrive corporativo.";  color="3" },
  @{ label="2. Slug do cliente"; desc="Definir ``cliente_id`` (kebab-case, único). Ex.: ``padaria-bom-pao``."; color="3" },
  @{ label="3. Clonar template"; desc="Comando ``cerebelo:novo-cliente``: clona ``01-Clientes/_template-cliente/`` → ``01-Clientes/{slug}/``."; color="2" },
  @{ label="4. Preencher CLIENTE.md"; desc="Preencher front-matter (schema C) e seções obrigatórias (``tom_voz``, ``publico_alvo``, ``restricoes``)."; color="2" },
  @{ label="5. Criar folder ClickUp"; desc="``@rpa-integrator`` cria space ClickUp dedicado. Salva ``clickup_folder_id`` no front-matter."; color="4" },
  @{ label="6. Criar pasta GDrive"; desc="``@rpa-integrator`` cria pasta GDrive. Salva ``gdrive_folder_id`` no front-matter."; color="4" },
  @{ label="7. Brand standards"; desc="Preencher ``00-Brand/`` com ``brand_color_primary``, ``brand_color_secondary``, tom de voz, logos, fontes."; color="6" },
  @{ label="8. Primeiro diagnóstico"; desc="Disparar ``@dir-diagnostico``. Output gera ``01-Diagnostico/diagnostico-inicial.md``."; color="5" },
  @{ label="9. Cliente ativo"; desc="Mudar ``status: ativo`` no front-matter. Aparece em [[../00-Dashboard/Clientes]]."; color="1" }
)

$x = 0; $y = 0; $w = 480; $h = 240; $gap = 560
$obNodes = @()
for ($i = 0; $i -lt $obSteps.Count; $i++) {
  $st = $obSteps[$i]
  $nid = NewId "o1" (Next3)
  $obNodes += $nid
  [void]$nodes3.Add(@{
    id=$nid; type="text"; x=$x; y=$y; width=$w; height=$h;
    text="## $($st.label)`n`n$($st.desc)";
    color=$st.color
  })
  # zigzag layout: right 5, down, left 5
  if ($i -lt 4) { $x += $gap }
  elseif ($i -eq 4) { $y += 320 }
  elseif ($i -lt 8) { $x -= $gap }
  else { $y += 320; $x = 0 }
}
for ($i = 0; $i -lt ($obNodes.Count - 1); $i++) {
  [void]$edges3.Add(@{
    id=(NewId "o2" (Next3));
    fromNode=$obNodes[$i];
    toNode=$obNodes[$i+1];
    toEnd="arrow"
  })
}

Write-Json -Path (Join-Path $canvasDir "Onboarding-Cliente.canvas") -Obj @{ nodes=$nodes3.ToArray(); edges=$edges3.ToArray() }

# ============================================================
# CANVAS 4 — Mapa Agentes (todos os 50+)
# ============================================================
$allAgents = @(
  @{ squad="kll-marketing"; handle="mkt-strategist"; codename="Estrategista" },
  @{ squad="kll-marketing"; handle="mkt-copy"; codename="Letra" },
  @{ squad="kll-marketing"; handle="mkt-art-director"; codename="Olho" },
  @{ squad="kll-marketing"; handle="mkt-social"; codename="Rede" },
  @{ squad="kll-marketing"; handle="mkt-traffic"; codename="Pista" },
  @{ squad="kll-marketing"; handle="mkt-seo"; codename="Bússola" },
  @{ squad="kll-marketing"; handle="mkt-analyst"; codename="Lupa" },
  @{ squad="kll-diagnostico"; handle="diag-questionnaire"; codename="Sonda" },
  @{ squad="kll-diagnostico"; handle="diag-marca360"; codename="Espelho" },
  @{ squad="kll-diagnostico"; handle="diag-strategist"; codename="Norte" },
  @{ squad="kll-diagnostico"; handle="diag-writer"; codename="Pena" },
  @{ squad="kll-gestao"; handle="gest-financeiro"; codename="Cofre" },
  @{ squad="kll-gestao"; handle="gest-comercial"; codename="Pipeline" },
  @{ squad="kll-gestao"; handle="gest-pessoas"; codename="Time" },
  @{ squad="kll-gestao"; handle="gest-okr"; codename="Norte" },
  @{ squad="kll-gestao"; handle="gest-process"; codename="Linha" },
  @{ squad="kll-juridico"; handle="jur-contracts"; codename="Cláusula" },
  @{ squad="kll-juridico"; handle="jur-trabalhista"; codename="Folha-Lei" },
  @{ squad="kll-juridico"; handle="jur-empresarial"; codename="Estatuto" },
  @{ squad="kll-juridico"; handle="jur-compliance"; codename="Conformidade" },
  @{ squad="kll-contabil"; handle="cont-fiscal"; codename="Apuração" },
  @{ squad="kll-contabil"; handle="cont-folha"; codename="Folha" },
  @{ squad="kll-contabil"; handle="cont-dre"; codename="Livro" },
  @{ squad="kll-contabil"; handle="cont-empresa-aberta"; codename="Caminho" },
  @{ squad="kll-tributario"; handle="trib-planning"; codename="Plano" },
  @{ squad="kll-tributario"; handle="trib-elisao"; codename="Atalho" },
  @{ squad="kll-tributario"; handle="trib-recovery"; codename="Recobro" },
  @{ squad="kll-tributario"; handle="trib-internacional"; codename="Mapa-Múndi" },
  @{ squad="kll-tributario"; handle="trib-software-bridge"; codename="Ponte" },
  @{ squad="kll-ia"; handle="ai-architect"; codename="Planta" },
  @{ squad="kll-ia"; handle="ai-prompt"; codename="Pena-IA" },
  @{ squad="kll-ia"; handle="ai-trainer"; codename="Treinador" },
  @{ squad="kll-ia"; handle="ai-evaluator"; codename="Júri" },
  @{ squad="kll-rpa"; handle="rpa-developer"; codename="Roda" },
  @{ squad="kll-rpa"; handle="rpa-integrator"; codename="Conector" },
  @{ squad="kll-rpa"; handle="rpa-monitor"; codename="Vigia" }
)

$nodes4 = New-Object System.Collections.ArrayList
$edges4 = New-Object System.Collections.ArrayList
$c4 = 0
function Next4 { $script:c4++; return $script:c4 }

$colY = 0
foreach ($s in $squads) {
  $agents = $allAgents | Where-Object { $_.squad -eq $s.id }
  $count = $agents.Count + 2  # +dir +qa
  $groupHeight = 200 + ($count * 110)

  # Group container
  $gid = NewId "m1" (Next4)
  [void]$nodes4.Add(@{
    id=$gid; type="group"; x=-200; y=$colY; width=$count * 0 + 1900; height=$groupHeight;
    label="$($s.emoji) Squad $($s.nome) — $count agentes"; color=$s.cor
  })

  # Squad README at left
  $sqNode = NewId "m2" (Next4)
  [void]$nodes4.Add(@{
    id=$sqNode; type="file"; x=-150; y=$colY+60; width=380; height=$groupHeight - 100;
    file="02-Squads/$($s.id)/README.md"; color=$s.cor
  })

  # Director
  $dirN = NewId "m3" (Next4)
  [void]$nodes4.Add(@{
    id=$dirN; type="file"; x=260; y=$colY+60; width=320; height=90;
    file="02-Squads/$($s.id)/Agentes/$($s.dir).md"; color=$s.cor
  })
  [void]$edges4.Add(@{ id=(NewId "m9" (Next4)); fromNode=$sqNode; toNode=$dirN; toEnd="arrow" })

  # QA
  $qaN = NewId "m4" (Next4)
  [void]$nodes4.Add(@{
    id=$qaN; type="file"; x=260; y=$colY+170; width=320; height=90;
    file="02-Squads/$($s.id)/Agentes/$($s.qa).md"; color=$s.cor
  })
  [void]$edges4.Add(@{ id=(NewId "m9" (Next4)); fromNode=$sqNode; toNode=$qaN; toEnd="arrow" })

  # L2 agents in column
  $ay = $colY + 60
  $ax = 620
  $perCol = 4
  $col = 0
  for ($i = 0; $i -lt $agents.Count; $i++) {
    $a = $agents[$i]
    $aN = NewId "m5" (Next4)
    [void]$nodes4.Add(@{
      id=$aN; type="file"; x=($ax + $col*340); y=($ay + ($i % $perCol)*100); width=320; height=90;
      file="02-Squads/$($a.squad)/Agentes/$($a.handle).md"; color=$s.cor
    })
    [void]$edges4.Add(@{ id=(NewId "m9" (Next4)); fromNode=$dirN; toNode=$aN; toEnd="arrow" })
    if (($i + 1) % $perCol -eq 0) { $col++ }
  }

  $colY += $groupHeight + 80
}

Write-Json -Path (Join-Path $canvasDir "Mapa-Agentes.canvas") -Obj @{ nodes=$nodes4.ToArray(); edges=$edges4.ToArray() }

Write-Output "OK — 4 canvases gerados:"
Get-ChildItem $canvasDir -Filter *.canvas | ForEach-Object {
  Write-Output ("  - " + $_.Name + " (" + [Math]::Round($_.Length/1024, 1) + " KB)")
}
