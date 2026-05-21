# Esquadrão KLL — Camada L2 (Execução)

Índice dos 8 squads de execução do sistema operacional da KLL Grupo (consultoria empresarial).

> Arquitetura completa do sistema KLL: **6 camadas** (L0 Master → L1 Diretores → L2 Squads → L3 QA → L4 Memória → L5 Comunicação).
> Esta pasta cobre exclusivamente a **L2 (Execução)** — agentes especialistas que entregam o output. As camadas vizinhas (L0/L1/L3/L4/L5) são referenciadas mas não implementadas aqui.

## Os 8 Squads

| # | Squad | Foco | Agentes | Status | Diretor (L1) | QA (L3) |
|---|---|---|---|---|---|---|
| 1 | `kll-marketing` | Marketing — estratégia, copy, arte, social, paid, SEO, performance | 7 | ✅ Fase 01 | `@dir-marketing` (Marca) | `@qa-marketing` |
| 2 | `kll-diagnostico` | Diagnóstico KLL — questionário, Marca 360°, estratégia, relatório | 4 | ✅ Fase 02 | `@dir-diagnostico` (Diag) | `@qa-diagnostico` |
| 3 | `kll-gestao` | Gestão — financeiro, comercial, pessoas, OKR, processos | 5 | ✅ Fase 02 | `@dir-gestao` (Gente) | `@qa-gestao` |
| 4 | `kll-juridico` | Jurídico — contratos, trabalhista, empresarial, compliance | 4 | ✅ Fase 03 (regulado/OAB) | `@dir-juridico` (Lex) | `@qa-juridico` |
| 5 | `kll-contabil` | Contabilidade — fiscal, folha, DRE, abertura | 4 | ✅ Fase 03 (regulado/CRC) | `@dir-contabil` (Conta) | `@qa-contabil` |
| 6 | `kll-tributario` | Tributário — planning, elisão, recovery, internacional, ponte SW | 5 | ✅ Fase 03 (regulado/alta criticidade — sandbox 30d) | `@dir-tributario` (Fisco) | `@qa-tributario` |
| 7 | `kll-ia` | IA — arquitetura, prompt, RAG, eval | 4 | ✅ Fase 04 | `@dir-ia` (Cérebro) | `@qa-ia` |
| 8 | `kll-rpa` | RPA — fluxos n8n, integrações, observabilidade | 3 | ✅ Fase 04 | `@dir-rpa` (Engrenagem) | `@qa-rpa` |
| | **Total** | | **36 agentes** | | | |

## Princípios fundadores (não negociáveis)

1. **Especialista único** — cada agente faz UMA coisa.
2. **Gate humano obrigatório** — nenhum output segue para cliente, próximo agente ou produção sem aprovação humana no ClickUp.
3. **Contexto isolado** — cada cliente tem ambiente próprio (Drive, Obsidian sub-vault, ClickUp folder). Carregamento via `@mem-context-loader` (L4).

## Stack operacional

| Camada | Ferramenta |
|---|---|
| Orquestração | `@kll-master` (L0) + MCP ClickUp |
| LLM | API Anthropic (Claude Sonnet / Opus) |
| Memória / RAG | Obsidian + Qdrant |
| Workflow / Estado | ClickUp (única fonte de verdade) |
| Notificação | Bot Telegram |
| Storage entregáveis | Google Drive API |
| Observabilidade | Langfuse |
| Versionamento | Git |

## Fluxo operacional padrão (happy path)

```text
ClickUp task → @kll-master (L0, via MCP ClickUp)
  → @dir-<area> (L1) carrega contexto via @mem-context-loader (L4)
  → quebra em subtasks para especialistas do squad (L2)
  → @qa-<area> (L3) revisa
  → gate humano no ClickUp
  → @comm-drive / @comm-gmail (L5) entrega
  → log no Obsidian + Langfuse
```

## Estrutura por squad (idêntica em todos)

```text
squads/kll-<nome>/
├── config.yaml              # metadados, agentes, dependências
├── README.md                # visão geral + tabela de agentes + quando usar
├── user-guide.md            # como ativar e operar
├── agents/                  # 1 arquivo por agente especialista
├── tasks/                   # 1 task por entregável principal
├── templates/               # outputs padronizados
├── checklists/qa-<area>.md  # checklist do @qa-<area> (L3)
└── data/frameworks.md       # frameworks aplicáveis ao squad
```

## Áreas reguladas (atenção redobrada)

Os 3 squads de áreas reguladas têm **disclaimer obrigatório** em todo agente e todo template:

- `kll-juridico` → disclaimer OAB (advogado(a) responsável valida).
- `kll-contabil` → disclaimer CRC (contador(a) responsável homologa).
- `kll-tributario` → disclaimer reforçado + **sandbox 30 dias** antes de cliente real + painel completo (OAB + CRC + Leonardo + Gustavo).

## Frameworks proprietários KLL

- **Marca 360°** — 4 camadas (identidade, percepção, experiência, performance). Detalhe em `kll-diagnostico/data/frameworks.md`.
- **Venda Leve vs. Venda Bruta** — distinção estratégica. Detalhe em `kll-diagnostico/data/frameworks.md`.
- **KLL Lean Funnel** — pipeline comercial padrão. Em `kll-gestao/data/frameworks.md`.
- **Vektor** — `// TODO: definir com Leonardo`.
- **AIOX** — metodologia de orquestração de agentes. Em `kll-ia/data/frameworks.md`.

## Próximas camadas (não implementadas aqui)

- **L0** `@kll-master` — orquestrador raiz.
- **L1** `@dir-<area>` — 8 diretores (um por squad L2).
- **L3** `@qa-<area>` — 8 QAs (um por squad L2) usando os checklists deste repositório.
- **L4** `@mem-context-loader` — carregador de pacote de contexto por cliente.
- **L5** `@comm-clickup`, `@comm-drive`, `@comm-telegram`, `@comm-gmail` — comunicação de saída.

## Como contribuir / evoluir um squad

1. Mudanças em estrutura (novos agentes, novas tasks, novos templates) ficam isoladas no squad correspondente.
2. Versionar via git com mensagem `feat(squads): {kll-nome} — {alteração}`.
3. Quando framework proprietário KLL for atualizado, refletir em `data/frameworks.md` do(s) squad(s) afetados.
4. Marcos `// TODO:` espalhados nos `frameworks.md` indicam onde Leonardo precisa preencher conteúdo proprietário ainda não documentado.

---

**Versão:** 1.0.0 · **Data de criação:** 2026-05-15 · **Autor:** `@squad-creator` (Craft)
