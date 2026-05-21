---
task: apurar-impostos-mensal
squad: kll-contabil
owner_agent: cont-fiscal
sla_hours: 120
gate: human_approval_required
regulated: true
---

# Task: Apurar impostos do mês

> ⚠️ Área regulada (CFC/CRC). Gate humano = contador(a) com CRC ativo.

## Objetivo

Entregar apuração mensal de tributos sobre receita do cliente (PIS, COFINS, ICMS, ISS, IRPJ, CSLL conforme regime), com SPED preparado para homologação CRC, em até 5 dias úteis após o fechamento do mês.

## Trigger

- Cron ClickUp: dia 1 de cada mês para apurar mês anterior.

## Steps

1. `@dir-contabil` carrega contexto + identifica contador(a) CRC responsável.
2. `@cont-fiscal` puxa export fiscal (NF-e, NFS-e) do mês.
3. Executa `*apurar` preenchendo `templates/relatorio-fiscal-mensal.md`.
4. Executa `*conciliar` (apurado × pago × recuperar).
5. Executa `*sped` preparando arquivos (SPED Fiscal, SPED Contribuições, EFD-Reinf).
6. `*handoff` para `@qa-contabil`.
7. Contador(a) CRC homologa e transmite (parte do(a) profissional habilitado(a) — não é o agente).

## Definition of Done

- [ ] Disclaimer CRC no início.
- [ ] Apuração completa por tributo com base legal.
- [ ] Conciliação fechada.
- [ ] SPED preparado.
- [ ] Divergências listadas.
- [ ] Checklist `qa-contabil` ✅.
- [ ] Contador(a) CRC homologou.
- [ ] Trace Langfuse no ClickUp.
