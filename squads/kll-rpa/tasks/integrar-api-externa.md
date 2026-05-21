---
task: integrar-api-externa
squad: kll-rpa
owner_agent: rpa-integrator
sla_hours: 120
gate: human_approval_required
---

# Task: Integrar API externa

## Objetivo

Configurar credenciais + spec completa de integração com API externa do cliente (CRM, ERP, banco, plataforma de pagamento, etc.), com retry, idempotência e (quando aplicável) webhook validado.

## Trigger

- Sub-task de `criar-fluxo-n8n` quando fluxo precisa de API externa.
- Task isolada para reintegração após mudança de provedor / API.

## Steps

1. `@dir-rpa` valida acesso às credenciais do cliente (em vault).
2. `@rpa-integrator` lê documentação da API completa.
3. Executa `*credencial` configurando OAuth/API key/Basic/JWT no n8n Credentials Store.
4. Executa `*spec` preenchendo `templates/integracao-api-spec.md`.
5. Executa `*retry` definindo política de retry + backoff + jitter.
6. (Quando webhook) `*webhook` configurando receiver + validação HMAC.
7. Testa em sandbox com dados-teste.
8. `*handoff` para `@rpa-monitor` para instrumentar a integração.
9. `*handoff` para `@qa-rpa`.

## Definition of Done

- [ ] Credencial via Credentials Store (sem texto plano).
- [ ] OAuth com refresh automático configurado (se aplicável).
- [ ] Webhook com validação HMAC (se aplicável).
- [ ] Retry com backoff exponencial + jitter + cap 5 tentativas.
- [ ] Idempotência em operações destrutivas.
- [ ] Spec documentada em `templates/integracao-api-spec.md`.
- [ ] Política de rotação 90 dias registrada.
- [ ] Mapeamento de erros HTTP → ação.
- [ ] Checklist `qa-rpa` ✅.
