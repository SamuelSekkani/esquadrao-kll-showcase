# Frameworks e base normativa — `kll-contabil`

> Material de referência para os 4 agentes. Sempre conferir a versão vigente ao período de competência.

## 1. Regimes tributários (Brasil)

| Regime | Característica | Quando aplicável |
|---|---|---|
| **Simples Nacional** | Lei Complementar 123/2006. Faixa até R$ 4,8 mi anual. | Pequenas empresas — anexos por atividade. |
| **Lucro Presumido** | Margem fixa de presunção sobre receita. | Até R$ 78 mi anual. |
| **Lucro Real** | Apuração sobre lucro contábil ajustado. | Acima de R$ 78 mi ou por opção. |
| **MEI** | LC 123/2006 art. 18-A. Faturamento até R$ 81 mil. | Profissional individual. |

## 2. Tributos sobre receita (Simples / Presumido / Real — operacional)

- **PIS/COFINS**: cumulativo (Presumido) / não cumulativo (Real) — Lei 10.637/2002 e 10.833/2003.
- **ICMS**: estadual. Substituição tributária (ST) regulamentada por convênios ICMS.
- **ISS**: municipal. LC 116/2003 + Lei Geral do Município.
- **IRPJ + CSLL**: federais, conforme regime.
- **INSS Patronal**: 20% sobre folha (regime geral) — variações por desoneração quando aplicável.

## 3. SPED (Sistema Público de Escrituração Digital)

- **SPED Fiscal (EFD-ICMS/IPI)**: estadual.
- **SPED Contribuições (EFD-Contribuições)**: PIS/COFINS federal.
- **ECD**: Escrituração Contábil Digital.
- **ECF**: Escrituração Contábil Fiscal.
- **eSocial**: trabalhista/previdenciário.
- **EFD-Reinf**: retenções e informações fiscais.

## 4. Folha de pagamento — referência

- **CLT** + **eSocial** + **Súmulas TST**.
- Verbas habituais: salário, 13º, férias + 1/3, FGTS (8%), INSS (5% a 14% empregado + 20% patronal regra geral).
- Verbas rescisórias: aviso prévio, saldo de salário, férias proporcionais + 1/3, 13º proporcional, multa do FGTS (40% em sem justa causa).

## 5. Plano de contas — referência

Plano de contas padrão KLL para clientes Simples Nacional / Presumido / Real:

> `// TODO: importar planos de contas padrão KLL do vault.`

## 6. Abertura de empresa — fluxo padrão

1. Definir tipo societário (MEI / LTDA / SLU / S.A.).
2. Buscar nome empresarial (busca prévia na JUCESP/JUCERJA/etc.).
3. Elaborar contrato social (com `@jur-empresarial`).
4. Registrar na Junta Comercial.
5. Obter CNPJ na Receita Federal.
6. Inscrição estadual e/ou municipal (conforme atividade).
7. Alvará de funcionamento na prefeitura.
8. Vigilância Sanitária / Corpo de Bombeiros / IBAMA (quando atividade exige).
9. Cadastros previdenciários (INSS, FGTS).
10. eSocial inicial.
