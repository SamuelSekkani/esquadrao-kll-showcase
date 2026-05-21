# Template — Mapa de Créditos Tributários Recuperáveis

> ⚠️ **Disclaimer KLL tributário.** Mapeamento PRELIMINAR. Pedido administrativo/judicial é conduzido pelo(a) tributarista OAB. Sandbox 30 dias obrigatório.

## Cabeçalho

- **Cliente:** {cliente}
- **Regime no período auditado:** {}
- **Período auditado:** {YYYY-MM} a {YYYY-MM} (5 anos)
- **Trace ID Langfuse:** {trace_id}
- **Responsável (agente):** @trib-recovery
- **Tributarista OAB responsável:** {nome + OAB}
- **Contador(a) CRC do cliente:** {nome + CRC}

## 1. Créditos mapeados

### 1.1 PIS/COFINS — exclusão do ICMS da base (Tema 69 STF)

- **Base legal:** Lei 10.637/2002 + Lei 10.833/2003 + RE 574.706/PR (Tema 69 STF).
- **Estabilidade jurisprudencial:** Alta — modulação STF maio/2021.
- **Fato gerador:** PIS/COFINS pagos com ICMS embutido na base.
- **Prazo prescricional:** 5 anos (CTN art. 168).
- **Período recuperável:** {YYYY-MM} a {YYYY-MM}.
- **Cálculo histórico:** R$ {}.
- **Atualização (Selic):** R$ {}.
- **Total recuperável atual:** R$ {}.
- **Risco:** Baixo.

### 1.2 ICMS-ST — reembolso (quando MVA real < presumida)

- **Base legal:** LC 87/1996 + Convênios ICMS aplicáveis ao estado.
- **Estabilidade:** Média (varia por estado).
- **Fato gerador:** ICMS-ST recolhido sobre MVA presumida acima da efetiva venda.
- **Prazo prescricional:** 5 anos.
- **Período recuperável:** {}.
- **Cálculo:** R$ {}.
- **Atualização:** R$ {}.
- **Total recuperável:** R$ {}.
- **Risco:** Médio.

### 1.3 INSS sobre verbas indenizatórias (1/3 férias, aviso prévio)

- **Base legal:** Lei 8.212/1991 + Súmula 67 TRF1 + ADI 5.230 (parcial).
- **Estabilidade:** Variável — verificar julgado atual por verba.
- **Fato gerador:** INSS pago sobre verbas com natureza indenizatória.
- **Prazo prescricional:** 5 anos.
- **Cálculo histórico:** R$ {}.
- **Atualização:** R$ {}.
- **Total recuperável:** R$ {}.
- **Risco:** Médio-Alto (depende do entendimento atual).

### 1.4 Outros créditos identificados

- {tipo + base legal + cálculo + risco}

## 2. Resumo

| Crédito | Período | Histórico (R$) | Atualizado (R$) | Risco | Confiança |
|---|---|---|---|---|---|
| PIS/COFINS Tema 69 | | | | Baixo | Alta |
| ICMS-ST | | | | Médio | Média |
| INSS verbas indenizatórias | | | | Médio-Alto | Média |
| Outros | | | | | |
| **TOTAL** | | | | | |

## 3. Documentos necessários por crédito

| Crédito | Documentos |
|---|---|
| PIS/COFINS Tema 69 | NF-e, EFD-Contribuições, DARFs, escrituração contábil |
| ICMS-ST | NF-e, SPED Fiscal, planilha de MVA real vs. presumida |
| INSS | Folha, holerites, GFIP/eSocial, comprovantes |

## 4. Caminho processual sugerido

- **Administrativo (PER/DCOMP):** Para créditos com tese pacificada (Tema 69 pós-modulação). Decisão do(a) tributarista OAB.
- **Judicial (Mandado de Segurança ou Ação Ordinária):** Para créditos com jurisprudência controvertida. Decisão do(a) tributarista OAB.

> Observação: indicação preliminar — execução exige tributarista OAB.

## 5. Sandbox 30 dias

| Marco | Atividade | Responsável |
|---|---|---|
| Dia 0 | Sign-off OAB | |
| Dia 0–15 | Refazer cálculos em ambiente isolado | |
| Dia 15–30 | Painel revisão | |
| Dia 30 | Go/No-Go para protocolo | |

## 6. Pontos para OAB tributarista

- {revisar estabilidade jurisprudencial das teses de risco médio/alto}
- {validar período recuperável após verificar trânsito em julgado em casos judiciais relevantes}

## Bloco QA + gate humano

- [ ] Checklist `qa-tributario` aplicado
- **Aprovado para sandbox por (OAB):** {}
- **Resultado painel:** {}
