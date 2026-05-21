# Template — Relatório Fiscal Mensal

> ⚠️ **Disclaimer KLL/CRC:** Apuração preparatória. SUJEITA à HOMOLOGAÇÃO do(a) contador(a) CRC.

## Cabeçalho

- **Cliente:** {cliente}
- **Período:** {MM/YYYY}
- **Regime:** Simples / Presumido / Real / MEI
- **Trace ID Langfuse:** {trace_id}
- **Responsável (agente):** @cont-fiscal
- **Contador(a) CRC responsável:** {nome + CRC}

## 1. Receita bruta do período

| Origem | Documentos | Valor (R$) |
|---|---|---|
| Vendas (NF-e) | qtd documentos | |
| Serviços (NFS-e) | qtd documentos | |
| Outras receitas | | |
| **Total** | | |

## 2. Apuração por tributo

| Tributo | Base de cálculo | Alíquota | Valor apurado | Base legal (com ano) |
|---|---|---|---|---|
| PIS | | | | Lei 10.637/2002 (não cumulativo) ou Lei 9.715/98 (cumulativo) |
| COFINS | | | | Lei 10.833/2003 ou Lei 9.718/98 |
| ICMS | | | | RICMS estado X — versão de {ano} |
| ISS | | | | LC 116/2003 + Lei municipal {ref} |
| IRPJ | | | | RIR/2018 |
| CSLL | | | | Lei 7.689/88 + Lei 9.430/96 |
| Simples (DAS) | | | | LC 123/2006 + tabela anexo {N} |

## 3. Reconciliação

| Tributo | Apurado | Pago / a pagar | Créditos a recuperar | Saldo |
|---|---|---|---|---|

## 4. Divergências detectadas

| # | Documento / linha | Divergência | Ação sugerida |
|---|---|---|---|

## 5. SPED preparado

| Arquivo | Período | Status |
|---|---|---|
| EFD-ICMS/IPI | | preparado / homologado / transmitido |
| EFD-Contribuições | | |
| EFD-Reinf | | |
| ECD | | |
| ECF | | |

## 6. Pontos para homologação CRC

- {linha com risco fiscal ou interpretação dúbia}

## Bloco QA + homologação

- [ ] Checklist `qa-contabil` aplicado
- **Homologado por (contador(a) CRC):** {nome + CRC}
- **Data:** {}
