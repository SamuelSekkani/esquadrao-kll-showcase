---
task: processar-folha-mensal
squad: kll-contabil
owner_agent: cont-folha
sla_hours: 72
gate: human_approval_required
regulated: true
---

# Task: Processar folha de pagamento mensal

> ⚠️ Área regulada. Gate humano = contador(a) CRC. Dados sensíveis mascarados no log.

## Objetivo

Processar folha do mês (proventos, descontos, encargos) + eventos eSocial em até 3 dias úteis após o fechamento do mês.

## Trigger

- Cron ClickUp: dia 1 de cada mês.

## Steps

1. `@dir-contabil` carrega contexto + identifica contador(a) CRC.
2. `@cont-folha` puxa cadastro de colaboradores + eventos do mês (admissões, demissões, faltas, HE, afastamentos).
3. Confere convenção coletiva vigente.
4. Executa `*folha` produzindo folha consolidada (com codinomes no log).
5. Executa `*encargos` apurando INSS patronal, FGTS, RAT, terceiros.
6. Executa `*esocial folha` preparando eventos para homologação.
7. Quando aplicável, executa `*rescisao` para colaboradores desligados.
8. `*handoff` para `@qa-contabil`.
9. Quando rescisão envolver complexidade jurídica: cross-check com `@jur-trabalhista`.
10. Contador(a) CRC homologa.

## Definition of Done

- [ ] Disclaimer CRC.
- [ ] Folha do mês fechada (bruto, líquido, encargos).
- [ ] Convenção coletiva citada por verba.
- [ ] Encargos sociais apurados.
- [ ] Eventos eSocial preparados.
- [ ] Dados sensíveis (CPF, salário) mascarados no Langfuse.
- [ ] Checklist `qa-contabil` ✅.
- [ ] Contador(a) CRC homologou.
