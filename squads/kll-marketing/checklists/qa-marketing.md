# Checklist QA — `qa-marketing` (L3)

Usado por `@qa-marketing` antes de liberar qualquer output do squad para o gate humano no ClickUp.

**17 itens binários** (✅ / ❌). Qualquer ❌ devolve para o agente responsável com nota de correção.

> **Fase 5 (2026-05-19):** itens 13–17 (Validação visual) adicionados para cobrir o novo output `images/` + `slides-manifest.md` gerado pelo `@mkt-art-director` via Imagen 3. Esses itens só aplicam quando a peça contém imagens — em peças text-only, marcar como N/A.

## Aderência

- [ ] **1.** O output segue o template oficial do squad (`templates/...`) sem omissões de seção.
- [ ] **2.** A voz da marca do cliente foi aplicada conforme `/00-Brand/{cliente}.md`.
- [ ] **3.** Os brand standards KLL foram preservados onde aplicável (rodapé, créditos, disclaimers).

## Conteúdo

- [ ] **4.** O output cumpre integralmente o brief recebido (objetivo, público, formato, SLA).
- [ ] **5.** Quando aplicável, cita framework usado (Marca 360°, SB7, Venda Leve/Bruta) e justifica a escolha.
- [ ] **6.** CTA (quando peça publicitária) é único, claro e mensurável.

## Isolamento e contexto

- [ ] **7.** Nenhum dado, nome, exemplo ou referência de outro cliente apareceu no output (sem cross-contamination).
- [ ] **8.** Pacote de contexto do cliente foi carregado via `@mem-context-loader` antes da execução.

## Observabilidade

- [ ] **9.** Trace Langfuse foi gerado e o `trace_id` está registrado no campo correspondente do ClickUp.
- [ ] **10.** Log estruturado existe em `/04-Logs-Agentes/{YYYY-MM-DD}/<handle>-<task-id>.md`.

## Fontes e direitos

- [ ] **11.** Imagens, citações e dados externos estão com fonte declarada e direitos compatíveis com uso comercial do cliente.

## Gate humano

- [ ] **12.** Status no ClickUp foi movido para **"Aguardando aprovação humana"** com link para o output e checklist preenchido em comentário.

## Validação visual (Fase 5 — para peças com imagens)

> Aplicar quando a peça tem `images/` + `slides-manifest.md` gerados pelo `@mkt-art-director`. Em peças text-only, marcar 13–17 como N/A.

- [ ] **13.** Cada imagem usa a paleta KLL (Navy `#052B68` + Turquesa `#00F9C9` + Off-White `#FBFAF7`), com Navy dominante e Turquesa como acento. Sem warm tones invasivos. Sem cores genéricas tipo "gradiente arco-íris".
- [ ] **14.** Nenhuma imagem tem deformações óbvias geradas por IA — mãos com 6 dedos, rostos derretidos, olhos assimétricos, anatomia quebrada. Se há figuras humanas, são fisicamente plausíveis (ou abstraídas o suficiente pra esconder o problema).
- [ ] **15.** Nenhuma imagem tem texto renderizado **ilegível** ou artefatos textuais ("letras alienígenas", palavras inventadas, ruído tipográfico). O texto da peça vive em camada externa de design (Canva/Figma) — IA gera só o fundo visual.
- [ ] **16.** Cada imagem está visualmente alinhada ao copy do slide correspondente — a metáfora visual reforça (ou pelo menos não contradiz) o conteúdo textual. Slide de "diagnóstico" não pode ter imagem de tema "marketing".
- [ ] **17.** Aspect ratio correto para o canal: `1:1` ou `4:5` para carrossel Instagram (em Fase 5 MVP, Imagen 3 gera `1:1` nativo — `4:5` é recorte humano posterior), `9:16` para Stories/Reels. `slides-manifest.md` declara o aspect usado e bate com os PNGs em `images/`.

---

**Veredito QA:**

- ✅ **APROVADO** — segue para gate humano.
- ⚠️ **CONCERNS** — segue para gate humano com observações marcadas (humano decide).
- ❌ **REPROVADO** — devolve para o agente responsável (citar item(s) reprovado(s) e correção esperada).
