# Template — Planejamento Tributário Anual

> ⚠️ **Disclaimer KLL tributário.** Planejamento PRELIMINAR + ESTRATÉGICO. Sandbox 30 dias obrigatório antes de cliente real.

## Cabeçalho

- **Cliente:** {cliente}
- **Exercício:** {YYYY}
- **Trace ID Langfuse:** {trace_id}
- **Responsável (agente):** @trib-planning
- **Tributarista OAB responsável:** {nome + OAB}
- **Contador(a) CRC do cliente:** {nome + CRC}
- **Painel sandbox:** OAB + CRC + Leonardo + Gustavo

## 1. Contexto do cliente

- **Atividade:** {}
- **Faturamento esperado:** R$ {}
- **Estrutura societária:** {}
- **Diagnóstico KLL atual:** {referência}

## 2. Regime tributário escolhido

Resumo do `templates/simulacao-regime.md` — cenário recomendado e justificativa.

## 3. Mapa de elisão lícita (do `@trib-elisao`)

| # | Oportunidade | Base legal | Propósito negocial real | Economia estimada (R$) | Risco | Status |
|---|---|---|---|---|---|---|

> Oportunidades classificadas como abusivas — listar e marcar `⚠️ VETADO` com justificativa.

## 4. Recuperação de créditos (do `@trib-recovery`)

Resumo do `templates/mapa-creditos.md` — total recuperável e plano processual (a cargo do(a) tributarista OAB).

## 5. Estrutura internacional (do `@trib-internacional`, quando aplicável)

> Apenas modelagem técnica preliminar. Sandbox + operador local + tributarista OAB para implementação.

## 6. Cronograma anual de obrigações

| Obrigação | Periodicidade | Mês | Responsável |
|---|---|---|---|
| DAS Simples | Mensal | Todos | @cont-fiscal |
| EFD-Contribuições | Mensal | Todos | @cont-fiscal |
| ECD | Anual | Maio | @cont-dre |
| ECF | Anual | Julho | @cont-dre |
| DCTF Web | Mensal | Todos | @cont-fiscal |
| eSocial folha | Mensal | Todos | @cont-folha |

## 7. KPIs de validação

| KPI | Baseline | Meta exercício |
|---|---|---|
| Carga tributária % receita | | |
| Créditos recuperados (R$ ano) | | |
| Compliance score (% obrigações no prazo) | | |
| Autuações ano | | 0 |

## 8. Sandbox 30 dias

| Marco | Atividade | Responsável | Data |
|---|---|---|---|
| Dia 0 | Sign-off OAB tributarista | | |
| Dia 0–15 | Simulação ambiente isolado + caso-teste | | |
| Dia 15–30 | Painel completo | | |
| Dia 30 | Go/No-Go aplicação | | |

## 9. Riscos e mitigação

| Risco | Probabilidade | Impacto | Mitigação |
|---|---|---|---|

## 10. Bloco QA + gate humano

- [ ] Checklist `qa-tributario` aplicado
- **Aprovado para sandbox por (OAB):** {}
- **Resultado painel:** {}
- **Aplicação em cliente real autorizada em:** {data}
