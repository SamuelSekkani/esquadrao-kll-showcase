# Template — Checklist LGPD (auditoria preliminar)

> ⚠️ **Disclaimer KLL:** Auditoria PRELIMINAR. NÃO substitui parecer de advogado(a) OAB nem trabalho de Encarregado/DPO formalmente nomeado.

## Cabeçalho

- **Cliente:** {cliente}
- **Data da auditoria:** {YYYY-MM-DD}
- **Auditor:** @jur-compliance
- **Advogado(a) responsável (OAB):** {nome + OAB}
- **DPO/Encarregado do cliente:** {nome ou "não nomeado"}
- **Trace ID Langfuse:** {trace_id}

## Status por item

Status: ✅ Conforme · 🟡 Parcial · ❌ Não conforme · ❔ Não aplicável

### 1. Estrutura mínima

| # | Item | Status | Evidência | Gap | Ação sugerida | Prazo |
|---|---|---|---|---|---|---|
| 1.1 | DPO/Encarregado nomeado (art. 41 LGPD) | | | | | |
| 1.2 | Política de Privacidade publicada | | | | | |
| 1.3 | Aviso de Privacidade no site | | | | | |
| 1.4 | Treinamento LGPD do time | | | | | |

### 2. Bases legais de tratamento (art. 7º e 11)

| # | Item | Status | Evidência | Gap | Ação | Prazo |
|---|---|---|---|---|---|---|
| 2.1 | Bases legais mapeadas por operação | | | | | |
| 2.2 | Consentimento captado com granularidade (quando base) | | | | | |
| 2.3 | Legítimo interesse documentado (LIA) quando base | | | | | |

### 3. ROPA — Registro das Operações (art. 37)

| # | Item | Status | Evidência | Gap | Ação | Prazo |
|---|---|---|---|---|---|---|
| 3.1 | Inventário de dados pessoais atualizado | | | | | |
| 3.2 | Inventário de dados pessoais SENSÍVEIS | | | | | |
| 3.3 | Mapeamento de fluxos (entrada/saída/compartilhamento) | | | | | |

### 4. Direitos dos titulares (art. 18)

| # | Item | Status | Evidência | Gap | Ação | Prazo |
|---|---|---|---|---|---|---|
| 4.1 | Canal para exercício de direitos | | | | | |
| 4.2 | Prazo de resposta (15 dias) configurado | | | | | |
| 4.3 | Procedimento documentado | | | | | |

### 5. Segurança da informação (art. 46–49)

| # | Item | Status | Evidência | Gap | Ação | Prazo |
|---|---|---|---|---|---|---|
| 5.1 | Controles técnicos (acesso, criptografia, backup) | | | | | |
| 5.2 | Controles administrativos (política, contrato com operador) | | | | | |
| 5.3 | Plano de resposta a incidentes | | | | | |

### 6. Operadores e compartilhamento (art. 39)

| # | Item | Status | Evidência | Gap | Ação | Prazo |
|---|---|---|---|---|---|---|
| 6.1 | Lista de operadores documentada | | | | | |
| 6.2 | Contratos com cláusulas LGPD com cada operador | | | | | |
| 6.3 | Transferência internacional formalizada quando há | | | | | |

### 7. Incidentes

| # | Item | Status | Evidência | Gap | Ação | Prazo |
|---|---|---|---|---|---|---|
| 7.1 | Procedimento de notificação à ANPD (art. 48) | | | | | |
| 7.2 | Histórico de incidentes (se houver) | | | | | |

## Resumo de gaps

| Severidade | Quantidade | Itens |
|---|---|---|
| Crítico | | |
| Alto | | |
| Médio | | |
| Baixo | | |

## Plano de ação priorizado

| # | Ação | Severidade | Sponsor | Prazo |
|---|---|---|---|---|

## Recomendação sobre DPO/Encarregado

- {ex.: "Cliente não tem DPO nomeado — recomendar nomeação imediata, art. 41 LGPD"}

## Bloco QA + gate humano

- [ ] Checklist `qa-juridico` aplicado
- **Aprovado por:** {advogado(a) OAB + DPO quando houver}
- **Data:** {}
