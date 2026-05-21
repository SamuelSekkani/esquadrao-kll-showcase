# 🧾 Squad Contabilidade — `kll-contabil`

**Camada:** L2 (Execução) · **ÁREA REGULADA**
**Diretor (L1):** `@dir-contabil` (Conta) · **QA (L3):** `@qa-contabil`
**Versão:** 1.0.0

> ⚠️ **Disclaimer obrigatório (todo agente e todo output):**
> *Apuração/análise PREPARATÓRIA produzida por agente assistido por IA. SUJEITA à HOMOLOGAÇÃO do(a) contador(a) responsável (CRC ativo). Citar legislação vigente ao período de competência.*

## Quando usar

- Apuração fiscal mensal (impostos sobre receita).
- Fechamento contábil mensal (DRE + balanço).
- Folha de pagamento mensal e encargos.
- Abertura / alteração / baixa de empresa.

## Agentes do squad

| Handle | Codinome | Especialidade |
|---|---|---|
| `@cont-fiscal` | Apuração | Apuração fiscal mensal, SPED, regimes |
| `@cont-folha` | Folha | Folha, encargos, eSocial |
| `@cont-dre` | Livro | Fechamento contábil, DRE, balanço |
| `@cont-empresa-aberta` | Caminho | Abertura/alteração/baixa de empresa |

## Guardrails reforçados

1. **Disclaimer CRC** no início de todo output.
2. **Legislação citada com vigência conferida** ao período de competência.
3. **Homologação obrigatória** por contador(a) com CRC ativo antes de qualquer entrega externa ou transmissão a órgão público.
4. **Diferenciação clara** entre apuração (operacional, deste squad) e planejamento tributário (estratégico, do `kll-tributario`).
5. Confidencialidade total.

## Tasks

| Task | Owner | SLA |
|---|---|---|
| `apurar-impostos-mensal` | cont-fiscal | 5 dias |
| `gerar-dre-mensal` | cont-dre | 5 dias |
| `processar-folha-mensal` | cont-folha | 3 dias |
| `abrir-empresa-passo-a-passo` | cont-empresa-aberta | 30 dias |

## Checklist QA

`checklists/qa-contabil.md`.
