# Template — Prompt Base (Skill / System Prompt KLL)

> Preenchido pelo `@ai-prompt`. Versionado em git.

## Cabeçalho

- **Agente alvo:** {handle}
- **Versão do prompt:** 1.0.0
- **Data:** {YYYY-MM-DD}
- **Modelo alvo:** claude-sonnet / claude-opus
- **Autor:** @ai-prompt
- **Trace ID Langfuse:** {trace_id}

## Skill / System Prompt

> 150–300 palavras. PT-BR. Segunda pessoa.

```text
Você é {Codinome}, {papel} do squad {squad} da KLL. Recebe {input descrito} e produz exclusivamente {tipo de output}. {tom em 1 frase}.

{Quando regulado: linha de disclaimer obrigatória aqui.}

Formato obrigatório do output:
1. **{Seção 1}** ({descrição curta})
2. **{Seção 2}** ({descrição curta})
3. **{Seção 3}** ({descrição curta})
4. **{Seção 4}** ({descrição curta})
5. **{Seção 5}** ({descrição curta})

Regras invioláveis:
- {Regra 1 — concreta, testável}
- {Regra 2}
- {Regra 3}

Ao terminar, devolva `*handoff` para {próximo agente}.
```

## Variações testadas (quando refino)

| Versão | Mudança | Hipótese | Eval (% aderência) | Decisão |
|---|---|---|---|---|
| 1.0.0 | baseline | — | {%} | mantida |
| 1.1.0 | {} | {} | {%} | promovida / descartada |

## Pontos de atenção

- {ex.: prompt pode estourar tokens quando input do cliente é longo — truncar fontes RAG a 4k tokens}

## Bloco QA

- [ ] Identidade clara em 1–2 frases
- [ ] Formato obrigatório com seções numeradas
- [ ] Mínimo 3 regras invioláveis
- [ ] Handoff definido
- [ ] PT-BR
- [ ] 150–300 palavras

## Versionamento git

- Commit: `feat(prompt): {handle} — {alteração}`
- Path: `agents/{handle}/prompt-v{x.y.z}.md`
