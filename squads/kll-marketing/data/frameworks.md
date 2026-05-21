# Frameworks aplicáveis — `kll-marketing`

Frameworks proprietários da KLL e públicos aplicáveis pelo squad de marketing. Cada agente deve consultar este documento ao formar a base estratégica da entrega.

## 1. Marca 360° (proprietário KLL)

Framework KLL de leitura completa da marca de um cliente em 4 camadas. Útil para `@mkt-strategist` e para todo briefing que envolve voz, posicionamento ou identidade.

| Camada | O que olha | Saída esperada |
|---|---|---|
| Identidade | Quem a marca é (propósito, valores, arquétipo, voz) | Pílula de identidade do cliente |
| Percepção | Como o mercado a vê hoje (ICP, posicionamento percebido) | Mapa de percepção |
| Experiência | Como o cliente é vivido nos pontos de contato | Diagnóstico de touchpoints |
| Performance | Como a marca converte e cresce (funil, métricas) | Painel de performance |

> `// TODO: detalhar com material proprietário da KLL — manuais, exemplos de aplicação, métricas de cada camada.`

## 2. SB7 — StoryBrand (Donald Miller)

Estrutura narrativa de 7 elementos. Usada por `@mkt-copy` e `@mkt-strategist` para framing de campanhas, landing pages e conteúdo de marca.

1. **Personagem** — cliente do cliente é o herói.
2. **Problema** — externo (visível), interno (sentimento), filosófico (injustiça).
3. **Guia** — a marca-cliente posicionada como mentor (não herói).
4. **Plano** — passos claros que o herói deve seguir.
5. **Chamada para ação** — direta + transitória.
6. **Evitar fracasso** — o que está em jogo.
7. **Aspiração / sucesso** — o estado final desejado.

Aplicação típica: hook do carrossel (problema), body (plano + guia), CTA final (chamada).

## 3. Venda Leve vs. Venda Bruta (proprietário KLL)

Distinção estratégica usada pela KLL para framing de mensagens.

- **Venda Bruta:** abordagem direta, transacional, otimizada para conversão imediata.
- **Venda Leve:** abordagem narrativa, relacional, construção de demanda latente.

> `// TODO: importar definição completa do vault KLL — quando usar cada uma, sinais de funil, exemplos.`

## 4. Vektor (proprietário KLL)

> `// TODO: definir — Leonardo precisa preencher o que é Vektor e como o squad de marketing aplica.`

## 5. AIOX (referência operacional)

A própria metodologia de orquestração do sistema KLL (CLI First → Observability → UI). Os agentes do squad de marketing operam sob este sistema mas não devem aplicar AIOX ao output para o cliente — exceto quando o cliente é uma operação de tecnologia. Para arquitetura de agentes, ver `kll-ia/data/frameworks.md`.

---

## Como cada agente usa esses frameworks

| Agente | Marca 360° | SB7 | Venda Leve/Bruta | Vektor | AIOX |
|---|---|---|---|---|---|
| `@mkt-strategist` | ✅ leitura completa | ✅ estrutura | ✅ define abordagem | TODO | — |
| `@mkt-copy` | ✅ voz | ✅ aplica | ✅ tom da peça | TODO | — |
| `@mkt-art-director` | ✅ identidade visual | — | — | TODO | — |
| `@mkt-social` | ✅ voz | — | ✅ adapta tom | TODO | — |
| `@mkt-traffic` | — | — | ✅ define ângulo de criativo | TODO | — |
| `@mkt-seo` | ✅ percepção (busca) | — | — | TODO | — |
| `@mkt-analyst` | ✅ performance | — | — | TODO | — |
