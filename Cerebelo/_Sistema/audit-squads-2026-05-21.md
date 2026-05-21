---
type: audit
nome: "Audit Dry-Run 8 Squads — Estado Pré-Fase 6"
versao: "1.0.0"
data: 2026-05-21
escopo: cross-squad
modo: read-only
tags:
  - audit
  - dry-run
  - rag
  - pre-fase-6
---

# 🔍 Audit Dry-Run — 8 Squads (Estado em 2026-05-21)

> Auditoria read-only do estado dos 8 squads antes do redesign da Fase 6 (polling cabeará gate humano obrigatório). Nenhum agente foi executado.

## Sumário executivo

| Total | RAG | Squads |
|---|---|---|
| 1 | 🟢 **PRODUÇÃO ASSISTIDA** | kll-marketing |
| 5 | 🟡 **PRONTO PARA TESTE** | kll-diagnostico, kll-juridico, kll-contabil, kll-tributario, kll-ia |
| 2 | 🔴 **PRECISA REFACTOR/CUIDADO** | kll-gestao, kll-rpa |

**Único squad com E2E real validado:** kll-marketing (task `86ahkb5jc`).
**Único squad com CRITICAL_RULE aplicado:** kll-marketing (mkt-art-director v3.1).
**Único squad com tool externa cabeada e testada:** kll-marketing (Imagen 4 via 3 specs).
**Squads regulados (P5 disclaimer):** kll-juridico, kll-contabil, kll-tributario.

---

## Tabela RAG completa

| Squad | L2 agents (refined) | dir | orchestrator | qa | CRITICAL_RULE? | Disclaimer? | Tool externa? | Gap conhecido | RAG |
|---|---|---|---|---|---|---|---|---|---|
| **kll-marketing** | 7 (Lupa, Olho v3.1, Letra, Bússola, Rede, Estrategista, Pista) | v1.2.0 generic | v1.2.0 generic | v1.1.0 generic | ✅ mkt-art-director v3.1 | ⚠️ condicional (OAB 205 se cliente é advocacia) | ✅ Imagen 4 (generate-images.ps1, imagen-client.md, imagen-prompt-template.md v3.1) | fato-015-candidato (~20-25% text-leak); apenas 1 L2 com CRITICAL_RULE; mkt-strategist/copy/analyst ainda v1.0 generic | 🟢 |
| **kll-diagnostico** | 4 (Sonda, Espelho, Norte, Pena) | v1.0.0 generic | v1.0.0 generic | v1.0.0 generic | ❌ | ❌ (área não regulada) | ❌ | E2E nunca rodado; sem tool externa (mas output é documento — não precisa); dir/orch/qa generic | 🟡 |
| **kll-juridico** | 4 (Cláusula, Folha-Lei, Estatuto, Conformidade) | v1.0.0 generic + disclaimer | v1.0.0 generic | v1.0.0 generic + disclaimer | ❌ | ✅ todos 6 agentes têm disclaimer | ❌ | E2E nunca rodado; sem CRITICAL_RULE para vedações OAB; risco regulatório alto se rodar sem gate | 🟡 |
| **kll-contabil** | 4 (Apuração, Folha, Livro, Caminho) | v1.0.0 generic + disclaimer | v1.0.0 generic | v1.0.0 generic + disclaimer | ❌ | ✅ todos 6 agentes têm disclaimer (CRC) | ❌ | E2E nunca rodado; sem CRITICAL_RULE para vedações contábeis; risco regulatório alto | 🟡 |
| **kll-tributario** | 5 (Plano, Atalho, Recobro, Mapa-Múndi, Ponte) | v1.0.0 generic + disclaimer | v1.0.0 generic + sandbox warning | v1.0.0 generic + disclaimer | ❌ | ✅ todos 7 agentes têm disclaimer + ⚠️ sandbox warning extra | ❌ | E2E nunca rodado; sandbox warning sinaliza maior risco; trib-software-bridge precisa de integração com sistemas fiscais externos (não cabeado) | 🟡 |
| **kll-ia** | 4 (Planta, Pena-IA, Treinador, Júri) | v1.0.0 generic | v1.0.0 generic | v1.0.0 generic + disclaimer | ❌ | ⚠️ apenas qa + ai-evaluator | ❌ | Meta-squad (cria/avalia outros agentes); depende dos outros squads estarem rodando pra ter material; risco baixo, mas sem propósito imediato no MVP | 🟡 |
| **kll-gestao** | 5 (Cofre, Pipeline, Time, Norte, Linha) | v1.0.0 generic | v1.0.0 generic | v1.0.0 generic | ❌ | ❌ (área não regulada strictly, mas trata de dados sensíveis — pessoas, finanças, OKRs) | ❌ | E2E nunca rodado; ausência de disclaimer apesar de tratar de dados pessoais sensíveis (LGPD); sem CRITICAL_RULE; dir/orch/qa generic | 🔴 |
| **kll-rpa** | 3 (Roda, Conector, Vigia) | v1.0.0 generic | v1.0.0 generic | v1.0.0 generic + disclaimer | ❌ | ⚠️ apenas qa + rpa-monitor | ✅ n8n.yaml (legacy fato-001 — preservado, não migrado pro @kll-master) | Único squad com n8n preservado (decisão fato-001); arquitetura diferente dos outros 7; precisa decisão estratégica antes de polling: migra ou trata como exceção | 🔴 |

---

## Análise por dimensão

### 1. Refinamento de L2 (todos têm)

Per fato-006, os 36 agentes L2 (4-7 por squad) foram instanciados como refined em 2026-05-18 — todos têm codename, framework próprio, disclaimers nos regulados, integração Cerebelo. Apesar do `status:` field vazio na maioria (só mkt-art-director v3.1 tem `status: refined` explícito), eles são funcionalmente refined.

### 2. Refinamento de dir/orchestrator/qa (só mkt)

Apenas kll-marketing tem dir/orchestrator/qa refined (v1.2.0/1.2.0/1.1.0). Os outros 7 squads estão em v1.0.0 generic — funcionais mas sem casos-de-uso ajustados, sem comando primário customizado, sem checklist específico expandido.

### 3. CRITICAL_RULE / VALIDATION_PRE_SUBMIT (só mkt-art-director)

Único agente do projeto inteiro com CRITICAL_RULE_ZERO_HEX + VALIDATION_PRE_SUBMIT é o mkt-art-director v3.1. Foi forjado nas 4 iterações pós-E2E (v2.1 → v3.0 → v3.1 + amendments). Os outros 60 agentes não passaram por estresse empírico equivalente.

### 4. Disclaimer regulatório (3 squads completos + 2 parciais)

- **Completos** (todos os agentes do squad têm disclaimer): kll-juridico, kll-contabil, kll-tributario
- **Parciais** (apenas alguns agentes): kll-marketing (art-director + qa quando OAB 205), kll-ia (qa + evaluator), kll-rpa (qa + monitor)
- **Sem disclaimer**: kll-diagnostico, kll-gestao

**Ponto de atenção:** kll-gestao trata dados sensíveis (pessoas, finanças, OKRs) mas não tem disclaimer LGPD/sigilo. Lacuna.

### 5. Tool externa cabeada (só mkt + rpa legacy)

- **kll-marketing**: Imagen 4 testado E2E (generate-images.ps1 + imagen-client.md + imagen-prompt-template.md v3.1)
- **kll-rpa**: n8n.yaml (legacy fato-001, preservado)

Os outros 6 squads não têm tool externa cabeada. Outputs são documentos markdown — não precisam de API externa pra render visual. Risco operacional menor.

### 6. E2E real

Apenas kll-marketing rodou E2E real (task `86ahkb5jc` ESG/M.Fer). Os outros 7 squads nunca tiveram smoke test ponta-a-ponta.

---

## Top 3 prioridades pra próxima sessão

Ranking por **proximidade-a-produção-assistida**:

### 🥇 1º — kll-diagnostico (mais simples + risco baixo)

**Por quê:**
- Não regulado (sem complexidade de disclaimer/OAB/CRC)
- 4 L2 refined com codenames + frameworks proprietários (Sonda, Espelho, Norte, Pena)
- Output é documento markdown (não imagem) → **zero risco do problema fato-015-candidato**
- Frameworks já documentados em Cerebelo/03-Conhecimento/Frameworks/ (Marca-360, SB7)
- 2º E2E lógico após mkt — valida o pipeline em domínio não-visual

**Próximos passos:**
1. Refinar dir-diagnostico v1.0 → v1.1 com comando primário (`*diagnosticar`)
2. Refinar squad-orchestrator v1.0 → v1.1 com sequência linear (questionnaire → marca360 → strategist → writer → qa)
3. Refinar qa-diagnostico v1.0 → v1.1 com checklist específico
4. Criar task ClickUp de teste no list `kll-diagnostico` (901327244883)
5. Rodar wave 1 → 5

### 🥈 2º — kll-juridico (regulado mas estruturado)

**Por quê:**
- 4 L2 refined com disclaimer ubíquo (Cláusula, Folha-Lei, Estatuto, Conformidade)
- Dir também tem disclaimer
- Próximo passo lógico pra área regulada
- Output é parecer/contrato — documento, não imagem
- Cliente real disponível (M.Fer pode ser cliente piloto via outro tipo de demanda — análise de contrato, parecer)

**Próximos passos:**
1. Refinar dir-juridico v1.0 → v1.1 com routing por tipo de demanda (contrato/trabalhista/empresarial/compliance)
2. **Criar `CRITICAL_RULE_OAB_205`** para mkt-art-director equivalente: vedação de promessa, comparação, oferta — análogo às regras do mkt-art-director v3.1
3. Refinar qa-juridico com checklist OAB 205 expandido
4. Cliente piloto: M.Fer (já onboardado) com demanda jurídica de teste

### 🥉 3º — kll-contabil (regulado, estrutura clara)

**Por quê:**
- 4 L2 refined com disclaimer ubíquo (Apuração, Folha, Livro, Caminho)
- Dir + QA com disclaimer
- Output é relatório/análise — documento formal
- Domínio bem-definido (DRE, fiscal, folha, empresa-aberta)

**Próximos passos:**
1. Refinar dir-contabil v1.0 → v1.1
2. **Criar `CRITICAL_RULE_CRC`** — equivalente do OAB 205 para área contábil (sem promessa de "redução garantida de imposto", sem comparação com concorrentes, etc)
3. Refinar qa-contabil com checklist específico

---

## Squads regulados — cuidado especial no polling (Fase 6)

Per princípio P5 (KLL): áreas reguladas têm disclaimer obrigatório + risco regulatório alto. No polling autônomo da Fase 6, **estes squads PRECISAM de tratamento diferenciado**:

| Squad | Regime regulatório | Atenção no polling |
|---|---|---|
| **kll-juridico** | OAB Provimento 205/2021 | NUNCA aprovar output sem revisão humana; status `aguardando aprovação` é **gate forte** (não soft) |
| **kll-contabil** | CRC + Resolução CFC | Outputs com declaração formal (DRE, parecer) só humano publica; nunca auto-publish |
| **kll-tributario** | CRC + sandbox warning + complexidade fiscal | Output em modo sandbox por padrão — humano valida "viabilidade real" antes; trib-software-bridge precisa de credenciais não automatizadas |
| **kll-marketing** (cliente OAB 205) | OAB 205 se cliente é advocacia | Já validado E2E — gate humano funciona (M.Fer ESG/01) |

**Implicação Fase 6:** O polling daemon **NÃO deve auto-aprovar** nenhum output desses 3 squads regulados. Status `aguardando aprovação` é **terminal pra autônomo** — sempre fica aguardando humano, sem timeout-to-publish. Email da Fase 7 ("revisar") é particularmente crítico aqui.

---

## Gaps cross-squad (próximas sessões)

| Gap | Squads afetados | Severidade |
|---|---|---|
| Apenas mkt tem dir/orchestrator/qa refined | 7 squads | Alta — bloqueia E2E |
| Apenas 1 agente (mkt-art-director) tem CRITICAL_RULE | 60 agentes | Alta — sem hardening pra produção regulada |
| LGPD/sigilo ausente em kll-gestao | kll-gestao | Média — gap de compliance |
| Sem smoke test pra agentes não-visuais | 7 squads | Média — não sabemos se prompts geram saída correta |
| Sem migração de kll-rpa do n8n pra @kll-master | kll-rpa | Baixa — decisão consciente (fato-001) |
| Apenas 1 cliente real onboarded em produção (mfer) | Todos | Baixa — MVP, esperado |

---

## Anti-pattern reconhecido (importante pra Fase 6)

O kll-marketing levou **5 iterações de template** (v2.0 → v2.1 → v3.0 → v3.1 + amendments) pra chegar em estado utilizável — e mesmo assim só como produtividade assistida (~20-25% variance, fato-015-candidato). Aplicar polling autônomo nos 7 squads ainda em v1.0 generic, sem ter passado por estresse equivalente, **vai expor os 7 squads em produção sem hardening**.

**Recomendação operacional para Fase 6:** ao cabear polling, **ativar apenas kll-marketing inicialmente** (whitelist por squad). Os outros 7 só entram no polling após terem passado pelo seu próprio E2E real + hardening de pelo menos 1 agente crítico equivalente ao mkt-art-director v3.1.

---

## Observação final

A Pré-Fase 6 entregou (a) o E2E real do squad pioneer + (b) hardening do agente mais crítico desse squad + (c) descoberta de variance inerente do modelo generativo. O **próximo movimento natural** não é polling — é replicar a curva de aprendizado do mkt-marketing nos outros 2-3 squads prioritários (diagnostico → juridico → contabil), pra que a Fase 6 cubra um conjunto **realmente funcional** de squads em vez de um zoo de v1.0 generic.
