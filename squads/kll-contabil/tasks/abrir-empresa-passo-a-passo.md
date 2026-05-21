---
task: abrir-empresa-passo-a-passo
squad: kll-contabil
owner_agent: cont-empresa-aberta
sla_hours: 720
gate: human_approval_required
regulated: true
---

# Task: Abrir empresa passo a passo

> ⚠️ Área regulada. Gate humano = contador(a) CRC + advogado(a) OAB (para contrato social).

## Objetivo

Conduzir abertura de empresa do cliente do "quero abrir" ao "CNPJ ativo com inscrições e alvará". Prazo estimado: 30 dias corridos (varia por estado/atividade).

## Trigger

- Task ClickUp `Tipo = Abertura de Empresa` com brief do cliente.

## Steps

1. `@dir-contabil` carrega brief + identifica contador(a) CRC e advogado(a) OAB.
2. `@cont-empresa-aberta` executa `*abrir` produzindo `templates/checklist-abertura-empresa.md`.
3. Pré-checks: nome empresarial, endereço, atividade CNAE.
4. Cross-check com `kll-tributario` para validar regime tributário pretendido (Simples / Presumido / Real).
5. Cross-check com `@jur-empresarial` para redigir contrato social.
6. Coordena: Junta Comercial → CNPJ Receita → inscrições estaduais/municipais → alvarás → vigilâncias → previdenciário → eSocial inicial.
7. Acompanha progresso etapa por etapa, atualiza ClickUp.
8. Ao final: `*handoff` para `@qa-contabil`.
9. Contador(a) CRC homologa cadastros e inicia ciclo contábil regular.

## Definition of Done

- [ ] Disclaimer CRC.
- [ ] Checklist `templates/checklist-abertura-empresa.md` 100% completo.
- [ ] CNPJ ativo.
- [ ] Inscrições estadual/municipal conforme atividade.
- [ ] Alvarás obtidos.
- [ ] Contrato social registrado (revisado por `@jur-empresarial` + advogado(a) OAB).
- [ ] Regime tributário definido com `kll-tributario`.
- [ ] eSocial inicial preparado.
- [ ] Checklist `qa-contabil` ✅.
- [ ] Contador(a) CRC homologou.
