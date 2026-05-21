# Checklist QA — `qa-juridico` (L3) · ÁREA REGULADA

12 itens binários. Qualquer ❌ devolve para o agente responsável e bloqueia entrega ao cliente.

## Disclaimer

- [ ] **1.** Disclaimer KLL obrigatório está presente no início do output (texto idêntico ao definido em `config.yaml`).

## Base legal e técnica

- [ ] **2.** Toda afirmação jurídica cita base legal (lei + artigo + ano da norma).
- [ ] **3.** Versão vigente da norma foi conferida no momento da redação.
- [ ] **4.** Jurisprudência (quando citada) tem referência válida e nota sobre estabilidade do entendimento.

## Conteúdo

- [ ] **5.** Output cumpre integralmente o brief do cliente / da task.
- [ ] **6.** Cláusulas-padrão KLL utilizadas estão marcadas como "padrão KLL" — adaptações foram explicitadas.
- [ ] **7.** Riscos relevantes para o cliente foram listados com nível (Alto / Médio / Baixo).

## Confidencialidade e contexto

- [ ] **8.** Nenhum dado, cláusula ou exemplo de outro cliente apareceu no output.
- [ ] **9.** Documentos confidenciais permaneceram no ambiente isolado do cliente.

## Profissional habilitado

- [ ] **10.** Advogado(a) KLL com OAB ativa foi designado(a) como responsável pelo gate humano e está identificado(a) no ClickUp.

## Observabilidade e fluxo

- [ ] **11.** Trace Langfuse registrado no ClickUp.
- [ ] **12.** Status ClickUp = "Aguardando aprovação humana (advogado responsável)".

---

**Veredito:**
- ✅ APROVADO (segue para gate humano com advogado)
- ⚠️ CONCERNS (segue com ressalvas)
- ❌ REPROVADO (devolve ao agente)
