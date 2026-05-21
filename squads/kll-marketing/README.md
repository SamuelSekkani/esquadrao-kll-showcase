# 📣 Squad Marketing — `kll-marketing`

**Camada:** L2 (Execução)
**Diretor (L1):** `@dir-marketing` · **QA (L3):** `@qa-marketing`
**Cor:** `#E0A928` · **Versão:** 1.0.0

Squad de execução de marketing para clientes da KLL. Cobre desde estratégia editorial até performance paga, sempre com especialista único por etapa, gate humano obrigatório e contexto isolado por cliente.

## Quando usar

- Cliente demanda peça de conteúdo (carrossel, vídeo, post, story).
- Cliente precisa de planejamento editorial ou calendário mensal.
- Cliente quer rodar campanha de tráfego pago (Meta/Google Ads).
- Cliente solicita relatório mensal de performance.
- Cliente precisa de otimização SEO técnica ou de conteúdo.

## Agentes do squad

| Handle | Codinome | Especialidade | Não faz |
|---|---|---|---|
| `@mkt-strategist` | Estrategista | Plano editorial, calendário, framing estratégico | Não escreve copy, não desenha, não opera ads |
| `@mkt-copy` | Letra | Copywriting e redação publicitária | Não cria estratégia, não define arte |
| `@mkt-art-director` | Olho | Direção de arte e briefing visual (humano ou IA) | Não escreve copy, não posta |
| `@mkt-social` | Rede | Postagem, adaptação por canal, engajamento | Não cria copy/arte do zero |
| `@mkt-traffic` | Pista | Meta Ads + Google Ads (briefing, gestão, otimização) | Não toca SEO orgânico nem social orgânico |
| `@mkt-seo` | Bússola | SEO técnico + conteúdo de busca | Não opera tráfego pago |
| `@mkt-analyst` | Lupa | Métricas e relatórios consolidados | Não executa, não planeja |

## Frameworks aplicáveis

- **Marca 360°** (KLL) — identidade, percepção, experiência, performance
- **SB7 / StoryBrand** — estrutura narrativa para copy
- **Vektor** (KLL) — `// TODO: detalhar com material da KLL`

Ver `data/frameworks.md` para o detalhamento.

## Fluxo operacional (happy path)

```
ClickUp task → @kll-master (L0, via MCP ClickUp)
  → @dir-marketing (L1) carrega contexto via @mem-context-loader
  → quebra em subtasks (mkt-strategist → copy → art-director → social ...)
  → @qa-marketing (L3) revisa
  → gate humano no ClickUp
  → @comm-drive / @comm-gmail (L5) entrega
  → log no Obsidian + Langfuse
```

## Como ativar

Veja `user-guide.md` para comandos e exemplos de execução.

## Tasks principais

| Task | Encadeamento | SLA |
|---|---|---|
| `criar-carrossel-instagram` | strategist → copy → art-director → social → qa | 24h |
| `briefing-campanha-trafego` | strategist → traffic → qa | 8h |
| `relatorio-mensal-performance` | analyst → qa | 24h |
| `calendario-editorial-mensal` | strategist → copy → qa | 24h |

## Templates disponíveis

- `templates/carrossel-instagram.md`
- `templates/relatorio-performance.md`
- `templates/briefing-campanha.md`
- `templates/calendario-editorial.md`

## Checklist de QA

`checklists/qa-marketing.md` — 12 itens binários usados pelo `@qa-marketing` antes de qualquer entrega seguir para o gate humano.

## Guardrails (válidos para todo agente do squad)

1. Aguardar aprovação humana no ClickUp antes de qualquer entrega final.
2. Nunca cruzar contexto entre clientes — sempre carregar pacote isolado via `@mem-context-loader`.
3. Aplicar a voz da marca do cliente (vault `/00-Brand/{cliente}.md`) e os brand standards KLL quando aplicável.
4. Logar input/output no Langfuse com `trace_id` registrado no ClickUp.
