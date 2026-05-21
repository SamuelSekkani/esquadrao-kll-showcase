# Checklist QA — `qa-contabil` (L3) · ÁREA REGULADA

11 itens binários. Qualquer ❌ devolve.

## Disclaimer

- [ ] **1.** Disclaimer KLL/CRC obrigatório está no início do output.

## Técnico

- [ ] **2.** Regime tributário do cliente identificado no documento.
- [ ] **3.** Legislação citada com versão vigente ao período de competência.
- [ ] **4.** Reconciliação batendo (DRE × balancete × movimentações bancárias quando aplicável).
- [ ] **5.** Apuração de tributos com base legal por linha (PIS art. X, ICMS DECRETO Y, ISS LC Z).
- [ ] **6.** Folha de pagamento com encargos sociais conferidos (INSS, FGTS, IRRF) — quando aplicável.

## Profissional habilitado

- [ ] **7.** Contador(a) responsável (CRC ativo) designado(a) e identificado(a) no ClickUp.

## Contexto e confidencialidade

- [ ] **8.** Nenhum dado de outro cliente apareceu no output.
- [ ] **9.** Documentos sensíveis permaneceram em ambiente isolado.

## Observabilidade e fluxo

- [ ] **10.** Trace Langfuse registrado no ClickUp.
- [ ] **11.** Status ClickUp = "Aguardando homologação (contador CRC)".

---

**Veredito:**
- ✅ APROVADO (segue para homologação CRC)
- ⚠️ CONCERNS (com ressalvas)
- ❌ REPROVADO (devolve)
