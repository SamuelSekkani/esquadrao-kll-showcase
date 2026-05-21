# Guia de uso — `kll-tributario`

> ⚠️ Área regulada + alta criticidade. **Sandbox 30 dias obrigatório.** Todo output → tributarista OAB + contador(a) CRC antes de cliente real.

## Pré-requisitos

- Contrato de assessoria tributária vigente com o cliente.
- Advogado(a) tributarista OAB designado(a).
- Contador(a) CRC do cliente designado(a).
- Acesso a histórico fiscal: 5 anos (para mapa de créditos).
- Ambiente de sandbox configurado.

## Comandos

| Comando | Descrição |
|---|---|
| `*help` | Lista comandos |
| `*planning` | Ativa `@trib-planning` |
| `*elisao` | Ativa `@trib-elisao` |
| `*recovery` | Ativa `@trib-recovery` |
| `*internacional` | Ativa `@trib-internacional` |
| `*software-bridge` | Ativa `@trib-software-bridge` |
| `*task {id}` | Executa task |
| `*qa` | Envia ao `@qa-tributario` |
| `*sandbox-status` | Mostra dias restantes de sandbox da recomendação |
| `*handoff` | Próximo agente |
| `*exit` | Sai |

## Fluxo padrão — Planejamento tributário anual

```text
1. @trib-planning simula 3 cenários de regime (Simples/Presumido/Real)
2. @trib-elisao identifica oportunidades de elisão lícita por cenário
3. @trib-recovery mapeia créditos recuperáveis dos últimos 5 anos
4. (Quando aplicável) @trib-internacional modela estrutura preliminar
5. @qa-tributario valida com checklist reforçado
6. Tributarista OAB revisa e assina
7. Sandbox: 30 dias em ambiente isolado + caso simulado
8. Sandbox aprovado → aplicar em cliente real
9. @comm-drive arquiva + @comm-gmail entrega
```

## O que NÃO fazer

- Não recomendar estrutura sem citar base legal completa (lei + decreto + IN).
- Não pular sandbox de 30 dias — princípio inegociável.
- Não usar técnicas de evasão (sonegação, simulação, fraude).
- Não cruzar planejamentos entre clientes.
- Não recomendar implementação internacional sem operador local registrado.
