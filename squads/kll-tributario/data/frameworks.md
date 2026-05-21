# Frameworks e base normativa — `kll-tributario`

> Sempre conferir vigência das normas citadas no momento da redação. Citar data de consulta.

## 1. Princípios fundamentais

### Elisão vs. Evasão
- **Elisão fiscal** — planejamento LÍCITO usando lacunas legais, opções fiscais e estruturas societárias permitidas. **Sempre permitida.**
- **Elisão abusiva** — uso de estrutura sem propósito negocial além da economia tributária. **Risco alto** — pode ser desconsiderada (CTN art. 116, parágrafo único).
- **Evasão fiscal** — sonegação, simulação, fraude. **CRIME (Lei 8.137/1990).** **Nunca recomendar.**

## 2. Regimes tributários (Brasil)

| Regime | Quem se enquadra | Tributos principais |
|---|---|---|
| **MEI** | Até R$ 81 mil/ano | DAS-MEI |
| **Simples Nacional** | Até R$ 4,8 mi/ano | DAS unificado por anexo |
| **Lucro Presumido** | Até R$ 78 mi/ano | IRPJ 15% + CSLL 9% + PIS 0,65% + COFINS 3% + ISS/ICMS |
| **Lucro Real** | Acima de R$ 78 mi ou opção | IRPJ 15% + adicional 10% + CSLL 9% + PIS 1,65% + COFINS 7,6% (não cumulativo) |

Base legal: **LC 123/2006** (Simples), **Lei 9.430/1996** (Presumido/Real), **CTN (Lei 5.172/1966)**, **Decreto 9.580/2018** (RIR).

## 3. Créditos tributários recuperáveis (Recovery)

### PIS/COFINS não cumulativos (Lucro Real)
- Lei 10.637/2002 (PIS) — créditos sobre insumos.
- Lei 10.833/2003 (COFINS) — idem.
- Tema 69 STF (RE 574.706) — exclusão do ICMS da base de cálculo do PIS/COFINS.

### ICMS-ST
- Substituição tributária — reembolso de ICMS-ST pago a maior quando venda final é abaixo do MVA.
- Convênios ICMS aplicáveis.

### INSS sobre verbas indenizatórias
- Súmula 67 TRF1 — não incidência sobre 1/3 férias.
- ADI 5.230 — discussões sobre aviso prévio indenizado.

### Insumos no setor de serviços
- Lei 12.973/2014 (Lucro Real).

## 4. Estruturas internacionais (modelagem preliminar)

> ⚠️ **Apenas modelagem técnica.** Implementação real só com tributarista OAB no Brasil + operador legal no país de destino registrado.

### Paraguai
- Regimes possíveis: Maquila, SAS Paraguai, Zonas Francas.
- Impostos: 10% IRACIS, 5% IDU, 10% IVA.
- Acordos: Mercosul.
- Atenção: ABT, BEPS, NÍVEL DE substância exigido.

### Suíça
- Cantões com tributação diferenciada (Zug, Schwyz, Lucerna).
- Holdings — regime especial.
- Atenção: requisitos de substância CFC rules brasileiras (Lei 12.973/2014 arts. 76–92).

### Princípios gerais para estruturas internacionais
- **Propósito negocial real** (não apenas tributário).
- **Substância econômica** no país de destino (escritório, equipe, atividade real).
- **Compliance CFC** (Controlled Foreign Company) brasileira.
- **Tratados Brasil ↔ país**.
- **BEPS** (OCDE — Base Erosion and Profit Shifting).

## 5. Sandbox 30 dias (Fase 03 — protocolo KLL)

Todo planejamento tributário desenvolvido pelo squad passa por sandbox antes de cliente real:

1. **Dia 0** — recomendação saída do squad com sign-off OAB tributarista.
2. **Dia 0–15** — simulação em ambiente isolado com dados-teste.
3. **Dia 15–30** — revisão por painel: OAB tributarista + CRC contador + Leonardo + Gustavo.
4. **Dia 30** — go/no-go para aplicação em cliente real.
5. Histórico de cada sandbox arquivado em `/sandbox-tributario/{recomendacao-id}/`.

## 6. Software tributário do Gustavo

Software proprietário de apoio tributário desenvolvido pelo Gustavo. Integração via API / CSV.

> `// TODO: documentar endpoints, autenticação, schema de dados do software do Gustavo (a definir com o Gustavo).`

`@trib-software-bridge` é o agente responsável por traduzir entre os agentes do squad e o software.
