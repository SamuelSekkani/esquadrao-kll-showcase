$ErrorActionPreference = "Stop"
$root = "C:\Users\Samukinha\Desktop\Esquadrão KLL\Cerebelo"

$squads = @(
  @{ id="kll-marketing"; nome="Marketing"; emoji="📣"; cor="#E0A928"; diretor_handle="dir-marketing"; diretor_codename="Maestro"; qa_handle="qa-marketing"; qa_codename="Filtro"; fase="Fase 01" },
  @{ id="kll-diagnostico"; nome="Diagnóstico"; emoji="🩺"; cor="#708090"; diretor_handle="dir-diagnostico"; diretor_codename="Bisturi"; qa_handle="qa-diagnostico"; qa_codename="Lente"; fase="Fase 01" },
  @{ id="kll-gestao"; nome="Gestão"; emoji="🏛️"; cor="#5B4FCF"; diretor_handle="dir-gestao"; diretor_codename="Gente"; qa_handle="qa-gestao"; qa_codename="Régua"; fase="Fase 01" },
  @{ id="kll-juridico"; nome="Jurídico"; emoji="⚖️"; cor="#3D4452"; diretor_handle="dir-juridico"; diretor_codename="Lex"; qa_handle="qa-juridico"; qa_codename="Toga"; fase="Fase 02" },
  @{ id="kll-contabil"; nome="Contabilidade"; emoji="🧾"; cor="#1A6B4A"; diretor_handle="dir-contabil"; diretor_codename="Conta"; qa_handle="qa-contabil"; qa_codename="Balanço"; fase="Fase 02" },
  @{ id="kll-tributario"; nome="Tributário"; emoji="🏦"; cor="#1A6B4A"; diretor_handle="dir-tributario"; diretor_codename="Fisco"; qa_handle="qa-tributario"; qa_codename="Cofre"; fase="Fase 03" },
  @{ id="kll-ia"; nome="IA"; emoji="🧠"; cor="#00C8A0"; diretor_handle="dir-ia"; diretor_codename="Cérebro"; qa_handle="qa-ia"; qa_codename="Eval"; fase="Fase 02" },
  @{ id="kll-rpa"; nome="RPA"; emoji="⚙️"; cor="#6B5B95"; diretor_handle="dir-rpa"; diretor_codename="Engrenagem"; qa_handle="qa-rpa"; qa_codename="Sentinela"; fase="Fase 02" }
)

$agents = @(
  # kll-marketing
  @{ squad="kll-marketing"; handle="mkt-strategist"; codename="Estrategista"; display="Estrategista de Marketing"; especialidade="Plano editorial, calendário, framing estratégico"; nao_faz="Não escreve copy, não desenha, não opera ads" },
  @{ squad="kll-marketing"; handle="mkt-copy"; codename="Letra"; display="Copy Strategist"; especialidade="Copywriting e redação publicitária"; nao_faz="Não cria estratégia, não define arte" },
  @{ squad="kll-marketing"; handle="mkt-art-director"; codename="Olho"; display="Art Director"; especialidade="Direção de arte e briefing visual (humano ou IA)"; nao_faz="Não escreve copy, não posta" },
  @{ squad="kll-marketing"; handle="mkt-social"; codename="Rede"; display="Social Media"; especialidade="Postagem, adaptação por canal, engajamento"; nao_faz="Não cria copy/arte do zero" },
  @{ squad="kll-marketing"; handle="mkt-traffic"; codename="Pista"; display="Traffic Manager"; especialidade="Meta Ads + Google Ads (briefing, gestão, otimização)"; nao_faz="Não toca SEO orgânico nem social orgânico" },
  @{ squad="kll-marketing"; handle="mkt-seo"; codename="Bússola"; display="SEO Specialist"; especialidade="SEO técnico + conteúdo de busca"; nao_faz="Não opera tráfego pago" },
  @{ squad="kll-marketing"; handle="mkt-analyst"; codename="Lupa"; display="Marketing Analyst"; especialidade="Métricas e relatórios consolidados"; nao_faz="Não executa, não planeja" },
  # kll-diagnostico
  @{ squad="kll-diagnostico"; handle="diag-questionnaire"; codename="Sonda"; display="Questionnaire Runner"; especialidade="Aplicação + tabulação do questionário KLL"; nao_faz="Não analisa, não escreve relatório" },
  @{ squad="kll-diagnostico"; handle="diag-marca360"; codename="Espelho"; display="Marca 360 Analyst"; especialidade="Análise pelas 4 camadas do Marca 360°"; nao_faz="Não estratégia, não redige relatório final" },
  @{ squad="kll-diagnostico"; handle="diag-strategist"; codename="Norte"; display="Diagnosis Strategist"; especialidade="Estratégia Venda Leve vs. Venda Bruta"; nao_faz="Não analisa marca, não redige" },
  @{ squad="kll-diagnostico"; handle="diag-writer"; codename="Pena"; display="Diagnosis Writer"; especialidade="Redação do relatório final no padrão KLL"; nao_faz="Não opina, não analisa — consolida" },
  # kll-gestao
  @{ squad="kll-gestao"; handle="gest-financeiro"; codename="Cofre"; display="Financeiro"; especialidade="DRE comentada, fluxo de caixa, indicadores de saúde financeira"; nao_faz="" },
  @{ squad="kll-gestao"; handle="gest-comercial"; codename="Pipeline"; display="Comercial"; especialidade="CRM, funil, previsão, ritmo comercial"; nao_faz="" },
  @{ squad="kll-gestao"; handle="gest-pessoas"; codename="Time"; display="Gestão de Pessoas"; especialidade="RH, cultura, performance, plano de carreira"; nao_faz="" },
  @{ squad="kll-gestao"; handle="gest-okr"; codename="Norte"; display="OKR/KPI"; especialidade="OKR/KPI: definição, calibragem, acompanhamento"; nao_faz="" },
  @{ squad="kll-gestao"; handle="gest-process"; codename="Linha"; display="Processos"; especialidade="Mapeamento de processos (BPMN simplificado) e POPs"; nao_faz="" },
  # kll-juridico
  @{ squad="kll-juridico"; handle="jur-contracts"; codename="Cláusula"; display="Contratos"; especialidade="Análise e redação de contratos"; nao_faz="" },
  @{ squad="kll-juridico"; handle="jur-trabalhista"; codename="Folha-Lei"; display="Trabalhista"; especialidade="Direito trabalhista (CLT, eSocial, rescisões)"; nao_faz="" },
  @{ squad="kll-juridico"; handle="jur-empresarial"; codename="Estatuto"; display="Empresarial"; especialidade="Societário, governança, contrato social, M&A"; nao_faz="" },
  @{ squad="kll-juridico"; handle="jur-compliance"; codename="Conformidade"; display="Compliance"; especialidade="Compliance, LGPD, ESG, políticas"; nao_faz="" },
  # kll-contabil
  @{ squad="kll-contabil"; handle="cont-fiscal"; codename="Apuração"; display="Fiscal"; especialidade="Apuração fiscal mensal, SPED, regimes"; nao_faz="" },
  @{ squad="kll-contabil"; handle="cont-folha"; codename="Folha"; display="Folha"; especialidade="Folha, encargos, eSocial"; nao_faz="" },
  @{ squad="kll-contabil"; handle="cont-dre"; codename="Livro"; display="DRE / Fechamento"; especialidade="Fechamento contábil, DRE, balanço"; nao_faz="" },
  @{ squad="kll-contabil"; handle="cont-empresa-aberta"; codename="Caminho"; display="Abertura/Baixa"; especialidade="Abertura/alteração/baixa de empresa"; nao_faz="" },
  # kll-tributario
  @{ squad="kll-tributario"; handle="trib-planning"; codename="Plano"; display="Planejamento Tributário"; especialidade="Planejamento tributário, simulação de regime"; nao_faz="" },
  @{ squad="kll-tributario"; handle="trib-elisao"; codename="Atalho"; display="Elisão Lícita"; especialidade="Elisão lícita, otimização — nunca evasão"; nao_faz="Nunca evasão fiscal" },
  @{ squad="kll-tributario"; handle="trib-recovery"; codename="Recobro"; display="Recuperação de Créditos"; especialidade="Recuperação de créditos PIS/COFINS, ICMS-ST, INSS"; nao_faz="" },
  @{ squad="kll-tributario"; handle="trib-internacional"; codename="Mapa-Múndi"; display="Tributário Internacional"; especialidade="Modelagem técnica preliminar de estruturas internacionais"; nao_faz="" },
  @{ squad="kll-tributario"; handle="trib-software-bridge"; codename="Ponte"; display="Software Bridge"; especialidade="Integração com software tributário do Gustavo"; nao_faz="" },
  # kll-ia
  @{ squad="kll-ia"; handle="ai-architect"; codename="Planta"; display="AI Architect"; especialidade="Arquitetura de agente/squad seguindo AIOX"; nao_faz="Não implementa código diretamente" },
  @{ squad="kll-ia"; handle="ai-prompt"; codename="Pena-IA"; display="Prompt Engineer"; especialidade="Engenharia e refino de prompts e skills"; nao_faz="" },
  @{ squad="kll-ia"; handle="ai-trainer"; codename="Treinador"; display="AI Trainer"; especialidade="RAG, dataset, exemplos, fine-tune leve"; nao_faz="" },
  @{ squad="kll-ia"; handle="ai-evaluator"; codename="Júri"; display="AI Evaluator"; especialidade="Eval framework, A/B, métricas de qualidade"; nao_faz="" },
  # kll-rpa
  @{ squad="kll-rpa"; handle="rpa-developer"; codename="Roda"; display="RPA Developer"; especialidade="Construção de fluxos n8n (e Make/Zapier quando necessário)"; nao_faz="" },
  @{ squad="kll-rpa"; handle="rpa-integrator"; codename="Conector"; display="RPA Integrator"; especialidade="Integrações: APIs, webhooks, OAuth"; nao_faz="" },
  @{ squad="kll-rpa"; handle="rpa-monitor"; codename="Vigia"; display="RPA Monitor"; especialidade="Observabilidade: Langfuse, Telegram, health checks"; nao_faz="" }
)

function Write-Utf8 {
  param([string]$Path, [string]$Content)
  $dir = Split-Path $Path -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
  [System.IO.File]::WriteAllText($Path, $Content, [System.Text.UTF8Encoding]::new($false))
}

# --- Squad READMEs ---
foreach ($s in $squads) {
  $n_l2 = ($agents | Where-Object { $_.squad -eq $s.id }).Count
  $n_total = $n_l2 + 2  # +diretor +qa
  $regulada = if ($s.id -in @("kll-juridico","kll-contabil","kll-tributario")) { "true" } else { "false" }
  $disclaimer = if ($regulada -eq "true") {
@"

> [!danger] Área regulada
> Todo output deste squad **deve** começar com disclaimer regulatório. Ver [[../../05-Operacao/Princípios]] e [[Templates/disclaimer-regulatorio|disclaimer-regulatorio]].
"@
  } else { "" }

  $readme = @"
---
type: squad
squad_id: "$($s.id)"
display_name: "Squad $($s.nome)"
diretor: "[[02-Squads/$($s.id)/Agentes/$($s.diretor_handle)]]"
qa: "[[02-Squads/$($s.id)/Agentes/$($s.qa_handle)]]"
cor: "$($s.cor)"
status: ativo
fase_roadmap: "$($s.fase)"
n_agentes: $n_total
area_regulada: $regulada
source: "squads/$($s.id)/"
tags:
  - squad
  - $($s.id -replace "kll-","")
---

# $($s.emoji) Squad $($s.nome) — ``$($s.id)``

**Camada:** L2 (Execução) · **Diretor (L1):** ``@$($s.diretor_handle)`` · **QA (L3):** ``@$($s.qa_handle)``
**Cor:** ``$($s.cor)`` · **Fase do roadmap:** $($s.fase)
$disclaimer

> [!info] Fonte
> Definição canônica (código): ``squads/$($s.id)/README.md``. Esta nota é o espelho legível em Obsidian.

## Agentes deste squad

Ver [[../../00-Dashboard/Agentes|Base Agentes]] filtrado por squad = ``$($s.id)``.

Lista direta:

- [[Agentes/$($s.diretor_handle)|@$($s.diretor_handle)]] (L1 · Diretor)
- [[Agentes/$($s.qa_handle)|@$($s.qa_handle)]] (L3 · QA)
"@

  foreach ($a in ($agents | Where-Object { $_.squad -eq $s.id })) {
    $readme += "`n- [[Agentes/$($a.handle)|@$($a.handle)]] — $($a.codename)"
  }

  $readme += @"


## Tasks executadas

Ver [[../../00-Dashboard/Tasks Ativas|Base Tasks]] filtrado por squad = ``$($s.id)``. Histórico em ``Tasks/``.

## Aprendizados

Lessons learned internos do squad: [[Aprendizados]].
Transversais (aplicam a outros squads): [[../../03-Conhecimento/Aprendizados/]].

## Templates de output

Ver ``squads/$($s.id)/templates/`` no repositório git. Templates são versionados no código, não no Cerebelo.

## Checklist QA

Definição: ``squads/$($s.id)/checklists/qa-$($s.id -replace "kll-","").md``. Aplicado por [[Agentes/$($s.qa_handle)|@$($s.qa_handle)]] antes de qualquer entrega.
"@
  Write-Utf8 -Path (Join-Path $root "02-Squads\$($s.id)\README.md") -Content $readme

  # --- Diretor stub ---
  $diretor_md = @"
---
type: agente
handle: "@$($s.diretor_handle)"
display_name: "Diretor(a) de $($s.nome)"
codename: "$($s.diretor_codename)"
layer: L1
squad: "[[02-Squads/$($s.id)/README]]"
director: "[[02-Squads/$($s.id)/Agentes/$($s.diretor_handle)]]"
qa: "[[02-Squads/$($s.id)/Agentes/$($s.qa_handle)]]"
status: em-desenvolvimento
versao: "0.1.0"
modelo_llm: "claude-opus-4-7"
ultima_execucao:
tasks_executadas: 0
taxa_aprovacao: 0
tags:
  - agente
  - diretor
  - $($s.id -replace "kll-","")
---

# $($s.diretor_codename) — ``@$($s.diretor_handle)``

> [!info] L1 · Diretor de squad
> Orquestra os agentes L2 deste squad. Recebe task do [[02-Squads/kll-ia/Agentes/ai-architect|@kll-master]], quebra em subtasks, distribui para especialistas, consolida output.

## Responsabilidades

- Carregar pacote de contexto do cliente via [[02-Squads/kll-ia/Agentes/ai-architect|@mem-context-loader]].
- Decompor a task em subtasks atômicas.
- Atribuir cada subtask ao especialista L2 correto.
- Receber outputs intermediários e validar consistência.
- Encaminhar para [[Agentes/$($s.qa_handle)|@$($s.qa_handle)]] (L3) antes do gate humano.

## Não faz

- Não executa especialização (delega ao L2).
- Não aprova output final (delega ao L3 + gate humano).

## Source

``// TODO: criar squads/$($s.id)/agents/$($s.diretor_handle).md``

## Histórico

- 2026-05-15 — v0.1.0 — Stub criado pelo Cerebelo.
"@
  Write-Utf8 -Path (Join-Path $root "02-Squads\$($s.id)\Agentes\$($s.diretor_handle).md") -Content $diretor_md

  # --- QA stub ---
  $qa_md = @"
---
type: agente
handle: "@$($s.qa_handle)"
display_name: "QA $($s.nome)"
codename: "$($s.qa_codename)"
layer: L3
squad: "[[02-Squads/$($s.id)/README]]"
director: "[[02-Squads/$($s.id)/Agentes/$($s.diretor_handle)]]"
qa: "[[02-Squads/$($s.id)/Agentes/$($s.qa_handle)]]"
status: em-desenvolvimento
versao: "0.1.0"
modelo_llm: "claude-opus-4-7"
ultima_execucao:
tasks_executadas: 0
taxa_aprovacao: 0
tags:
  - agente
  - qa
  - $($s.id -replace "kll-","")
---

# $($s.qa_codename) — ``@$($s.qa_handle)``

> [!info] L3 · Quality Assurance do squad
> Última instância antes do gate humano. Aplica checklist binário do squad para aprovar/reprovar cada output.

## Responsabilidades

- Aplicar ``squads/$($s.id)/checklists/qa-$($s.id -replace "kll-","").md`` em todo output.
- Verdict: **APROVADO** (segue para gate humano) ou **REPROVADO** (volta ao L2 com feedback).
- Capturar aprendizado se identificar padrão recorrente → [[03-Conhecimento/Aprendizados/]].
- Nunca aprovar com checklist parcial — todos os itens devem ser binários.

## Não faz

- Não executa a tarefa (delega ao L2).
- Não toma decisão de negócio (delega ao gate humano).
- Não comunica com cliente (delega ao L5).

## Source

``// TODO: criar squads/$($s.id)/agents/$($s.qa_handle).md``

## Histórico

- 2026-05-15 — v0.1.0 — Stub criado pelo Cerebelo.
"@
  Write-Utf8 -Path (Join-Path $root "02-Squads\$($s.id)\Agentes\$($s.qa_handle).md") -Content $qa_md

  # --- Aprendizados.md ---
  $apr_md = @"
---
type: indice
nome: "Aprendizados — $($s.nome)"
squad: "[[02-Squads/$($s.id)/README]]"
tags:
  - indice
  - aprendizado
  - $($s.id -replace "kll-","")
---

# Aprendizados — Squad $($s.nome)

Lessons learned internos deste squad. Para aprendizados que atravessam squads, usar [[../../03-Conhecimento/Aprendizados/]].

## Aprendizados desta squad

> [!info] Vazio
> Nenhum aprendizado registrado ainda. Adicione via [[../../_Sistema/Templates-Notas/template-aprendizado|template-aprendizado]].

## Como capturar

1. Após task entregue, [[Agentes/$($s.qa_handle)|@$($s.qa_handle)]] identifica padrão.
2. Cria nota usando schema E em ``03-Conhecimento/Aprendizados/`` (se transversal) **ou** acrescenta entrada aqui (se interno).
3. Linka aos agentes que devem aplicar (``aplicar_em``).
"@
  Write-Utf8 -Path (Join-Path $root "02-Squads\$($s.id)\Aprendizados.md") -Content $apr_md
}

# --- Agentes L2 ---
foreach ($a in $agents) {
  $s = $squads | Where-Object { $_.id -eq $a.squad } | Select-Object -First 1
  $nao_faz_section = if ($a.nao_faz) { @"

## Não faz

$($a.nao_faz).
"@ } else { "" }

  $md = @"
---
type: agente
handle: "@$($a.handle)"
display_name: "$($a.display)"
codename: "$($a.codename)"
layer: L2
squad: "[[02-Squads/$($s.id)/README]]"
director: "[[02-Squads/$($s.id)/Agentes/$($s.diretor_handle)]]"
qa: "[[02-Squads/$($s.id)/Agentes/$($s.qa_handle)]]"
status: em-desenvolvimento
versao: "1.0.0"
modelo_llm: "claude-sonnet-4-7"
ultima_execucao:
tasks_executadas: 0
taxa_aprovacao: 0
tags:
  - agente
  - $($s.id -replace "kll-","")
---

# $($a.codename) — ``@$($a.handle)``

> [!info] L2 · Especialista do squad [[../README|$($s.nome)]]
> $($a.especialidade).

## Especialidade

$($a.especialidade).
$nao_faz_section

## Source

Definição canônica (código): ``squads/$($s.id)/agents/$($a.handle).md``
Ver também: [[../README|README do squad]].

## Integração com Cerebelo

1. Recebe pacote de [[../../kll-ia/Agentes/ai-architect|@mem-context-loader]] do cliente ativo.
2. Cria/atualiza nota da task em ``02-Squads/$($s.id)/Tasks/{task-id}.md`` (schema A).
3. Salva outputs intermediários em ``01-Clientes/{cliente}/`` com wikilink reverso.
4. Registra log em ``04-Logs-Agentes/{YYYY-MM-DD}/$($a.handle)-{task-id}.md`` (schema D).
5. Encaminha para [[$($s.qa_handle)|@$($s.qa_handle)]] (L3) ao concluir.

## Histórico

- 2026-05-15 — v1.0.0 — Stub criado pelo Cerebelo a partir de ``squads/$($s.id)/agents/$($a.handle).md``.
"@
  Write-Utf8 -Path (Join-Path $root "02-Squads\$($s.id)\Agentes\$($a.handle).md") -Content $md
}

Write-Output "OK — $($squads.Count) squads + $($agents.Count) L2 + $($squads.Count * 2) (dir+qa) = $($squads.Count + $agents.Count + ($squads.Count*2)) files"
