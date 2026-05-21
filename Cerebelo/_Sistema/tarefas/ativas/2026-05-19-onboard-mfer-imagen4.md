---
type: tarefa
nome: "Onboarding M.Fer + Migração Imagen 4 + Art-Director dinâmico"
status: em_execucao
data_abertura: 2026-05-19
owner: "@humano + sessão IA"
fase: "5+"
branch: fase5/imagen-integration
tags:
  - onboarding-cliente
  - mfer
  - imagen-4
  - art-director-dinamico
  - boutique-law-firm
  - oab-205-2021
---

# Onboarding M.Fer + Migração Imagen 4 + Art-Director dinâmico

## Contexto

Continuação da Fase 5 (`fase5/imagen-integration`). Três frentes simultâneas pra destravar o teste E2E real com o cliente M. Ferreira Advogados (boutique de advocacia tradicional, SP+DF):

1. **Onboardar M.Fer** como cliente — estrutura `clientes/mfer/` + `CLIENTE.md` completo com brand sóbria (verde-noite, papel envelhecido, Playfair/Garamond/Plex Mono), compliance OAB 205/2021, 3 personas, 4 eixos editoriais.
2. **Migrar Imagen 3 → Imagen 4** — Imagen 3 foi descontinuado pelo Google em 2026-05. Substituto: `imagen-4.0-generate-001`. Mudou também: auth via header `x-goog-api-key` (não mais query string), `safetyFilterLevel` removido do body. Validado empiricamente pelo Leonardo via smoke test em 2026-05-19.
3. **Adaptar @mkt-art-director** pra ler brand do cliente dinamicamente — hoje paleta KLL hardcoded; precisa ler `clientes/{slug}/00-Contexto/CLIENTE.md` em runtime e usar a paleta/tipografia/estética declaradas.

## Escopo

### Parte A — Onboardar M.Fer
- A.1 Criar estrutura: `clientes/mfer/00-Contexto/` + `clientes/mfer/marketing/2026-05/`.
- A.2 Criar `clientes/mfer/00-Contexto/CLIENTE.md` completo (briefing v1 consolidado: posicionamento, 3 personas, paleta 7 cores, tipografia 3 famílias, 2 logos, tom de voz com calibragem PREFIRA→EVITE, compliance OAB 205/2021 vinculante).
- A.3 Criar `clientes/mfer/00-Contexto/briefing-completo.md` (referência).

### Parte B — Imagen 4
- B.1 Atualizar `squads/kll-marketing/tools/imagen-client.md`: modelo, auth, parâmetros.
- B.2 Atualizar `squads/kll-marketing/tools/imagen-prompt-template.md` (placeholders dinâmicos — ver Parte C).
- B.3 Atualizar `squads/kll-marketing/agents/mkt-art-director.md`: chamada REST corrigida.
- B.4 Atualizar `docs/setup/configurar-gemini-api.md`: smoke test refletindo v4 + header auth.
- B.5 Registrar `fato-010` em `Cerebelo/_Sistema/fatos.json`.

### Parte C — Art-director dinâmico
- C.1 Refatorar `@mkt-art-director`:
  - Passo PRE-FLIGHT: ler custom field `Cliente` da task ClickUp → normalizar slug → ler `clientes/{slug}/00-Contexto/CLIENTE.md` → extrair brand.
  - Mapeamento `nome cliente → slug`.
  - Fallback: aborta com erro se `clientes/{slug}/` não existe.
  - Tabela "Como traduzir brand pro prompt Imagen".
- C.2 Atualizar `imagen-prompt-template.md`:
  - Placeholders `{{paleta_dominante}}`, `{{cor_destaque}}`, `{{estetica}}`.
  - Instrução de fallback.

## Decisões congeladas

- **Branch:** continua na `fase5/imagen-integration` (não cria branch novo — é continuação da Fase 5).
- **Modelo Imagen:** `imagen-4.0-generate-001` (validado empiricamente pelo Leonardo em 2026-05-19).
- **Auth:** header `x-goog-api-key` (não mais `?key=` query string).
- **safetyFilterLevel:** REMOVIDO do body (não aceito mais em v4).
- **Slug map mfer:** "M. Ferreira Advogados" / "M.Fer" / "MFer" / "MF Advogados" → `mfer`.
- **Slug map grupokll:** "Grupo KLL" / "KLL Operação" → `grupokll`.
- **Cliente não-onboarded:** ABORTA com erro pro humano (não cria diretório automaticamente).

## Commits planejados (3 atômicos)

1. `[fase5+] onboard cliente mfer (M. Ferreira Advogados) — CLIENTE.md + estrutura`
2. `[fase5+] fix Imagen 4 (deprecated v3) + header auth + remove safetyFilterLevel`
3. `[fase5+] art-director dinamico: le brand do cliente + slug map + fallback`

## Estado pós-conclusão

Sistema pronto pra teste E2E real com cliente M.Fer:
- Cliente onboarded com brand boutique de advocacia (verde-noite, papel envelhecido, sobriedade Playfair/Garamond) — divergente da paleta KLL.
- Imagen 4 funcional via header auth.
- @mkt-art-director gera prompts respeitando a brand do cliente declarado na task ClickUp.

## Histórico

- 2026-05-19 — tarefa aberta, sessão IA executando.
