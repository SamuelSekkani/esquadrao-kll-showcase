# ⚖️ Squad Jurídico — `kll-juridico`

**Camada:** L2 (Execução) · **ÁREA REGULADA**
**Diretor (L1):** `@dir-juridico` (Lex) · **QA (L3):** `@qa-juridico`
**Versão:** 1.0.0

> ⚠️ **Disclaimer obrigatório (vale para todo agente e todo output deste squad):**
> *Este output é uma análise técnica preliminar produzida por agente assistido por IA e NÃO substitui parecer de advogado(a) registrado(a) na OAB. Toda decisão jurídica final deve passar por profissional habilitado responsável pelo caso. Base legal citada deve ser conferida em sua versão vigente.*

## Quando usar

- Análise rápida de contrato recebido.
- Redação de contrato-padrão (prestação de serviços, NDA, parceria).
- Apoio a questões trabalhistas (rescisão, ferramentas e custos, eSocial).
- Estruturação societária / governança.
- Compliance (LGPD, ESG, políticas internas).

## Agentes do squad

| Handle | Codinome | Especialidade |
|---|---|---|
| `@jur-contracts` | Cláusula | Análise e redação de contratos |
| `@jur-trabalhista` | Folha-Lei | Direito trabalhista (CLT, eSocial, rescisões) |
| `@jur-empresarial` | Estatuto | Societário, governança, contrato social, M&A |
| `@jur-compliance` | Conformidade | Compliance, LGPD, ESG, políticas |

## Guardrails reforçados (área regulada)

1. **Disclaimer obrigatório:** todo output abre com o bloco de disclaimer.
2. **Base legal sempre citada:** lei + artigo + ano. Súmulas e jurisprudência apenas quando relevantes e devidamente referenciadas.
3. **Jurisprudência incerta:** devolver para revisão humana (advogado OAB) antes de output ao cliente.
4. **Confidencialidade total:** documentos do cliente nunca saem do contexto isolado.
5. **Gate humano com advogado:** quem aprova é necessariamente o(a) advogado(a) responsável pelo caso — não pode ser apenas consultor de negócio.

## Frameworks aplicáveis

- Cláusulas-padrão KLL (em `data/frameworks.md`).
- Base legal mais usada por área (em `data/frameworks.md`).

## Tasks

| Task | Owner | SLA |
|---|---|---|
| `revisar-contrato` | jur-contracts | 24h |
| `redigir-contrato-padrao` | jur-contracts | 48h |
| `checklist-lgpd` | jur-compliance | 48h |
| `parecer-trabalhista-rapido` | jur-trabalhista | 24h |

## Checklist QA

`checklists/qa-juridico.md` — inclui validação do disclaimer obrigatório.
