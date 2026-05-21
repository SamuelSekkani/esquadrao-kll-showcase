# Template — POP padrão KLL

> Preenchido pelo `@gest-process`. 1 arquivo por processo. Salvar em `Drive/{cliente}/gestao/processos/{slug-do-processo}/`.

## Cabeçalho

- **Cliente:** {cliente}
- **Processo:** {verbo + objeto, ex.: "Atender chamado de suporte"}
- **Versão:** 1.0 — {YYYY-MM-DD}
- **Responsável pelo POP:** @gest-process
- **Trace ID Langfuse:** {trace_id}

## 1. Contexto

- **Por que este processo existe:** {1 frase}
- **Resultado esperado:** {1 frase}
- **Quando o processo deve ser executado:** {gatilho}

## 2. Atores e sistemas

| Ator (cargo) | Responsabilidade |
|---|---|

| Sistema/Ferramenta | Como é usado |
|---|---|

## 3. Fluxo As-Is (BPMN simplificado)

```mermaid
flowchart TD
    A[Gatilho: ...] --> B[Ator X: ação]
    B --> C{Decisão?}
    C -->|Sim| D[Ação Y]
    C -->|Não| E[Ação Z]
    D --> F[Resultado]
    E --> F
```

Marcar passos automatizáveis com `🤖` antes do nome da ação.

## 4. Fluxo To-Be (quando aplicável)

```mermaid
flowchart TD
    A[Gatilho otimizado] --> B[...]
```

## 5. Passos detalhados (POP escrito)

| # | Ator | Ação | Sistema | Tempo estimado | Critério de feito |
|---|---|---|---|---|---|
| 1 | | | | | |
| 2 | | | | | |
| 3 | | | | | |

## 6. Gargalos identificados (As-Is)

- {bullet — hipótese}

## 7. Passos automatizáveis (para `kll-rpa`)

| Passo # | O que pode ser automatizado | Ferramenta sugerida |
|---|---|---|

## 8. Exceções conhecidas

| Exceção | Como tratar |
|---|---|

## 9. SLA do processo

- **Tempo total esperado (happy path):** {}
- **Frequência:** {quantas vezes por dia/semana/mês}

## 10. Bloco QA + gate humano

- [ ] Checklist `qa-gestao` aplicado
- [ ] Dono do processo no cliente validou
- **Aprovado por:** {consultor + dono}
- **Comentários:**
