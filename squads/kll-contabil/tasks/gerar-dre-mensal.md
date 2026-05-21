---
task: gerar-dre-mensal
squad: kll-contabil
owner_agent: cont-dre
sla_hours: 120
gate: human_approval_required
regulated: true
---

# Task: Gerar DRE e balanço mensal

> ⚠️ Área regulada. Gate humano = contador(a) CRC.

## Objetivo

Fechar contabilmente o mês: DRE + balanço patrimonial + balancete, com conciliações fechadas e ECD/ECF preparados, em até 5 dias úteis.

## Trigger

- Cron ClickUp: após `apurar-impostos-mensal` e `processar-folha-mensal` do mês.

## Steps

1. `@dir-contabil` confirma que apuração fiscal e folha do mês estão fechadas.
2. `@cont-dre` puxa lançamentos + extratos bancários.
3. Executa `*conciliar` (bancos × fiscal × folha).
4. Executa `*fechar` produzindo balancete.
5. Executa `*dre` preenchendo `templates/dre-padrao.md`.
6. Executa `*balanco` produzindo balanço patrimonial.
7. Executa `*ecd` / `*ecf` preparando arquivos para homologação.
8. `*handoff` para `@qa-contabil`.
9. Contador(a) CRC homologa.

## Definition of Done

- [ ] Disclaimer CRC.
- [ ] Conciliações fechadas (bancos, fiscal, folha).
- [ ] DRE no padrão `templates/dre-padrao.md`.
- [ ] Balanço patrimonial fechado.
- [ ] Divergências sinalizadas (se restarem).
- [ ] ECD/ECF preparado.
- [ ] Checklist `qa-contabil` ✅.
- [ ] Contador(a) CRC homologou.
