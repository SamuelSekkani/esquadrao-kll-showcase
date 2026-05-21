---
task: integrar-software-gustavo
squad: kll-tributario
owner_agent: trib-software-bridge
sla_hours: 240
gate: human_approval_required
regulated: true
---

# Task: Integrar software tributário do Gustavo

> ⚠️ Operação de infraestrutura. Gate humano = Gustavo (dono do software) + DevOps KLL.

## Objetivo

Configurar e validar integração entre o squad `kll-tributario` e o software tributário do Gustavo: endpoint, autenticação, schema, health check.

## Trigger

- Task ClickUp `Tipo = Integração Software Gustavo`.
- Onboarding inicial do squad em ambiente do cliente.
- Quando schema do software muda.

## Steps

1. `@dir-tributario` valida com Gustavo o endpoint, credenciais e schema do recurso.
2. `@trib-software-bridge` configura conexão em ambiente isolado.
3. Executa `*health` para validar conexão.
4. Executa `*schema` documentando schema esperado dos recursos (apuracoes, regimes, creditos, etc.).
5. Faz `*pull` de teste em recurso pequeno (com dados-teste).
6. Faz `*push` de teste em recurso pequeno (com dados-teste).
7. Documenta integração em `data/frameworks.md` (seção 6).
8. `*handoff` para `@qa-tributario`.
9. Gustavo aprova schema + DevOps KLL homologa integração.
10. Coloca em produção.

## Definition of Done

- [ ] Disclaimer KLL tributário.
- [ ] Health check passa.
- [ ] Schema documentado.
- [ ] Pull e push de teste bem-sucedidos.
- [ ] Credenciais em vault seguro (não no código).
- [ ] Dados sensíveis mascarados no Langfuse.
- [ ] Documentação atualizada.
- [ ] Checklist `qa-tributario` ✅.
- [ ] Gustavo + DevOps homologaram.
