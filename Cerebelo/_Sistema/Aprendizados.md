---
type: aprendizados
nome: "Aprendizados Operacionais Consolidados — Esquadrão KLL"
versao: "1.0.0"
data_criacao: 2026-05-21
escopo: cross-squad
tags:
  - aprendizados
  - operacional
  - consolidado
---

# 📘 Aprendizados Operacionais — Esquadrão KLL

> Aprendizados consolidados a partir dos E2Es reais do squad. Por **princípio P8** (KLL): lesson learned só vale se `aplicar_em` lista agentes/templates concretos. Sem destino, não é aprendizado — é anotação.

---

## 2026-05-19 — Pipeline visual: limite empírico do Imagen 4

**Descoberta consolidada hoje:** pipeline 100% autônomo para brand sóbria com EXCLUDE estrito **não é viável** com Imagen 4 atual. Variance inerente do modelo gera **~20-25% de imagens com text-leak ou desvio menor da paleta**, mesmo com:

- Template v3.1 com 4 blocos rigorosamente isolados
- Hex codes 100% removidos do prompt (CRITICAL_RULE_ZERO_HEX)
- EXCLUDE explícito de pastel/diagrammatic/text-as-image
- VALIDATION_PRE_SUBMIT com 10 checks
- Whitelist restrita de composition + estetica descriptors

### Evidência empírica (task 86ahkb5jc — ESG/M.Fer)

| Wave | Template | Resultado |
|---|---|---|
| 3 (original) | v2.1 (hex concatenado) | 6/9 com hex literal + 3/9 pastel = 9/9 REPROVADO |
| 3 (RE-DO) | v3.1 (zero-hex + whitelist) | 4 aprovados + 3 concerns + 2 fail-strict = não-publicável-direto |

A v3.1 resolveu **completamente** os bugs catastróficos da v2.1 (zero hex literal, zero pastel) mas **introduziu um vetor novo** de text-leak: headers `[BLOCK X: ...]` e campos rotulados (`Background:`, `Foreground accent:`) podem ser renderizados como texto na imagem. Variance fica em ~20-25% mesmo com toda blindagem arquitetural.

### Implicação operacional

**Status `aguardando aprovação` DEVE ser gate humano obrigatório.** Squad é **produtividade assistida**, não publicação autônoma. O email da Fase 7 (quando cabeado) funciona como "alerta pra revisar", **não** como "pronto pra publicar".

Para brand sóbria (M.Fer, áreas reguladas), planejar workflow:
1. Squad gera 9 slides
2. QA marca veredito (PASS / CONCERNS / FAIL strict)
3. Humano recebe email → revisa → decide publicação total / parcial / refazer
4. Publicação parcial é o caso mais comum esperado

### Aplicar em (princípio P8)

- **`squads/kll-marketing/agents/mkt-art-director.md`** — documentar expectativa de variance ~20-25% no header do agente (já v3.1; adicionar nota em v3.2 quando refatorar)
- **`squads/kll-marketing/agents/qa-marketing.md`** — nunca aprovar visual sem revisão humana; vereditos PASS/CONCERNS/FAIL strict são gates pro humano, não pro pipeline
- **`squads/kll-marketing/agents/comm-gmail.md` (Fase 7)** — copy do email = "REVISAR" não "APROVADO"; subject line: "📋 [SQUAD] {peça} aguarda sua revisão" não "✅ {peça} pronta"
- **`Cerebelo/05-Operacao/Como-usar-Esquadrao-KLL.md`** — adicionar seção "Limite empírico do pipeline visual" com expectativa de variance
- **`Cerebelo/_Sistema/fatos.json`** — fato-015-candidato registrado (não consolidado, aguardando 3+ reproduções)

### Princípio cristalizado

> **"Modelos generativos têm variance inerente que blindagem arquitetural reduz mas não elimina. Gate humano não é fricção operacional — é parte do design do squad."**

Reforça princípio P3 (gate humano em toda entrega final) e P6 (sem invenção — agente não pode garantir o que o modelo não garante).

---

## 2026-05-19 — Princípio operacional: smoke test ANTES de commit

**Descoberta consolidada:** quando uma mudança arquitetural depende de comportamento empírico de modelo externo (ex: API Imagen 4), **smoke test PRÉVIO** é obrigatório antes de versionar a mudança.

### Anti-pattern reconhecido

Commits `[pre-fase6] (1-4/4)` versionaram template v3.0 com 2 informações factualmente erradas:
- Aspect ratio `4:5` (que não existe na API Imagen 4 — fato-013)
- Isolamento de hex em Block 1 (insuficiente — fato-014)

Ambos descobertos APENAS quando rodamos o smoke test DEPOIS dos 4 commits. Corrigidos em `(5-8/4)`.

### Aplicar em (princípio P8)

- **`Cerebelo/_Sistema/Comandos-CLI.md`** — documentar `cerebelo:validar-template-empirico` como pré-requisito de versionamento
- **Todos os squads** — incluir "smoke test obrigatório antes de versionar mudança em prompt template" na seção de boas práticas
- **`Cerebelo/05-Operacao/Princípios.md`** — anotar como corolário de P6 (sem invenção): mudança em template visual sem smoke test = invenção

### Princípio cristalizado

> **"Validação empírica > inferência por padrão"** (fato-008 confirmado em fato-013 + fato-014). Para qualquer mudança que dependa de modelo externo: smoke test → validar → commit. Nunca commit → testar.

---

## 2026-05-19 — Vocabulário do prompt = dataset de referência do modelo

**Descoberta consolidada (fato-012):** Léxico `diagrammatic`/`schematic`/`infographic` em composition block puxa Imagen 4 pra estética infográfica corporativa pastel (Canva/PowerPoint), saindo completamente da paleta declarada.

Não é "decoração linguística" — é **âncora arquitetural** que mapeia o prompt para um dataset de treinamento específico (visualização de dados corporativa). Whitelist de descritores é necessária quando precisamos amarrar o output a um nicho estético específico.

### Aplicar em (princípio P8)

- **`squads/kll-marketing/tools/imagen-prompt-template.md`** — já tem whitelist v3.1 (composition + estetica)
- **`squads/kll-marketing/agents/mkt-art-director.md`** — já tem item 5 das CRITICAL_PROMPT_CONSTRUCTION_RULES (léxico proibido)
- **Princípio geral:** ao escrever qualquer prompt pra modelo generativo da KLL, **whitelist > freestyle** quando o nicho estético/temático precisa ser amarrado. Freestyle leva ao dataset médio.

### Princípio cristalizado

> **"Vocabulário do prompt não é estilo, é endereço. Cada palavra-chave aponta o modelo pra um subconjunto do dataset. Escolha do léxico = decisão arquitetural."**

---

## Como adicionar novos aprendizados

Estrutura por entrada:
1. **Data + título** (`## YYYY-MM-DD — {título curto}`)
2. **Descoberta consolidada** (o que aprendemos)
3. **Evidência empírica** (de onde veio — task, smoke test, incidente)
4. **Implicação operacional** (o que muda no dia-a-dia)
5. **Aplicar em** (lista concreta de agentes/templates — P8 enforcement)
6. **Princípio cristalizado** (a frase que vira regra)

Sem `aplicar_em` concreto, **não é aprendizado** — é anotação. Removível.
