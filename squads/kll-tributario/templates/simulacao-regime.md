# Template — Simulação de Regime Tributário

> ⚠️ **Disclaimer KLL tributário:** Simulação PRELIMINAR + ESTRATÉGICA. NÃO substitui OAB tributarista nem CRC. Sandbox 30 dias obrigatório antes de cliente real.

## Cabeçalho

- **Cliente:** {cliente}
- **Atividade (CNAE):** {}
- **Faturamento anual esperado:** R$ {}
- **Estrutura societária atual:** {tipo + n.º sócios}
- **Período de simulação:** {ano-base + horizonte 12 meses}
- **Trace ID Langfuse:** {trace_id}
- **Responsável (agente):** @trib-planning
- **Tributarista OAB responsável:** {nome + OAB} ← gate humano
- **Contador(a) CRC do cliente:** {nome + CRC}

## 1. Cenários simulados

### Cenário A — Simples Nacional (Anexo {N})

- **Enquadramento legal:** LC 123/2006 art. 17 + Anexo {N}.
- **Base de cálculo:** receita bruta acumulada 12 meses.
- **Alíquota efetiva projetada:** {%}.
- **Carga tributária projetada (ano):** R$ {}.
- **Complexidade operacional:** Baixa.
- **Riscos:** {bullet}.
- **Vantagens:** {bullet}.

### Cenário B — Lucro Presumido

- **Enquadramento legal:** Lei 9.430/1996.
- **Margem de presunção:** {% por atividade}.
- **Carga tributária projetada (ano):** R$ {}.
- **Complexidade operacional:** Média.
- **Riscos:** {bullet}.
- **Vantagens:** {bullet}.

### Cenário C — Lucro Real (Anual / Trimestral)

- **Enquadramento legal:** Decreto 9.580/2018 (RIR) + Lei 9.430/1996.
- **Base de cálculo:** lucro contábil ajustado.
- **Carga tributária projetada (ano):** R$ {}.
- **Complexidade operacional:** Alta.
- **Riscos:** {bullet}.
- **Vantagens:** {bullet — créditos PIS/COFINS não cumulativos, dedução de despesas etc.}.

## 2. Tabela comparativa

| Dimensão | Simples | Presumido | Real |
|---|---|---|---|
| Carga tributária projetada (R$ ano) | | | |
| Complexidade operacional | Baixa | Média | Alta |
| Acessórias / obrigações | Simples DAS | EFD-Contribuições, ECD, ECF | EFD, ECD, ECF, eLALUR, DCTFWeb |
| Restituição PIS/COFINS | Não | Não | Sim (créditos) |
| Risco fiscal | {} | {} | {} |
| Recomendado para o cliente | {✅/❌} | {} | {} |

## 3. Recomendação preliminar

- **Cenário recomendado:** {A/B/C}.
- **Justificativa:** {3 a 5 frases amarradas a fato do cliente + base legal}.
- **Trade-offs aceitos:** {}.
- **Trade-offs rejeitados:** {}.

## 4. Plano de sandbox 30 dias

| Marco | Atividade | Responsável | Data |
|---|---|---|---|
| Dia 0 | Sign-off OAB tributarista | Tributarista | |
| Dia 0–15 | Simulação em ambiente isolado com dados-teste | @trib-planning + @trib-software-bridge | |
| Dia 15–30 | Revisão por painel (OAB + CRC + Leonardo + Gustavo) | Painel | |
| Dia 30 | Go/No-Go para aplicação em cliente real | Painel | |

## 5. Pontos para OAB tributarista revisar

- {ponto 1}
- {ponto 2}

## Bloco QA + gate humano

- [ ] Checklist `qa-tributario` aplicado
- **Aprovado para sandbox por (OAB):** {}
- **Data:** {}
- **Resultado painel dia 30:** {go / no-go / revisar}
