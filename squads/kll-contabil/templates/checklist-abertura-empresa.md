# Template — Checklist de Abertura de Empresa

> ⚠️ **Disclaimer KLL/CRC:** Checklist preparatório. SUJEITO à HOMOLOGAÇÃO do(a) contador(a) CRC e à revisão do(a) advogado(a) OAB para a parte societária.

## Cabeçalho

- **Cliente:** {nome / razão social pretendida}
- **Tipo societário pretendido:** MEI / LTDA / SLU / S.A.
- **Atividade (CNAE principal):** {código + descrição}
- **CNAEs secundários:** {códigos}
- **Capital social proposto:** R$ {}
- **Sócios:** {nome + %}
- **Endereço comercial:** {}
- **Regime tributário pretendido:** Simples / Presumido / Real / MEI
- **Trace ID Langfuse:** {trace_id}
- **Contador(a) CRC:** {nome + CRC}
- **Advogado(a) OAB (contrato social):** {nome + OAB}

## Pré-checks

- [ ] Nome empresarial disponível (busca prévia na Junta).
- [ ] Endereço comercial elegível para atividade (zoneamento).
- [ ] Atividade requer alvará especial (vigilância sanitária, ambiental, bombeiros)?
- [ ] Sócios sem impedimento legal (consulta cadastral).
- [ ] Regime tributário validado com `kll-tributario`.

## Etapas

### 1. Junta Comercial (Estado)

- [ ] Viabilidade do nome (DBE / Redesim) gerada.
- [ ] Contrato social redigido por `@jur-empresarial` e revisado por advogado(a) OAB.
- [ ] Registro requerido.
- [ ] Registro deferido — Nº NIRE: {}
- **Prazo estimado:** 5 a 10 dias úteis.

### 2. Receita Federal (CNPJ)

- [ ] CNPJ requerido via Redesim.
- [ ] CNPJ ativo — Nº: {}
- **Prazo:** automático após Junta (1 a 3 dias).

### 3. Inscrição Estadual (quando aplicável)

- [ ] Cliente exerce atividade com ICMS? Sim/Não.
- [ ] IE requerida.
- [ ] IE ativa — Nº: {}
- **Prazo:** varia por estado.

### 4. Inscrição Municipal (ISS)

- [ ] Inscrição CCM requerida.
- [ ] CCM ativa — Nº: {}
- **Prazo:** varia por município.

### 5. Alvará de Funcionamento

- [ ] Alvará requerido na prefeitura.
- [ ] Alvará emitido — Nº: {}
- **Prazo:** varia por município.

### 6. Vigilâncias (quando aplicável)

- [ ] Vigilância Sanitária (alimentação, saúde, beleza).
- [ ] Corpo de Bombeiros (AVCB).
- [ ] Ambiental (IBAMA / órgão estadual).

### 7. Cadastros previdenciários

- [ ] FGTS/CEF cadastro.
- [ ] INSS cadastro.

### 8. eSocial inicial

- [ ] S-1000 (Informações do Empregador) transmitido.
- [ ] Tabelas (S-1010, S-1020, S-1030) populadas.

### 9. Sistema fiscal e contábil

- [ ] Sistema contábil/fiscal configurado.
- [ ] Plano de contas inicial.
- [ ] Certificado Digital A1/A3 emitido para CNPJ.

## Cronograma estimado

| Etapa | Início | Fim previsto | Status |
|---|---|---|---|

## Pontos para homologação CRC + revisão OAB

- {ex.: revisar cláusula X do contrato social com OAB antes de protocolar Junta}

## Bloco QA + homologação

- [ ] Checklist `qa-contabil` aplicado
- **Homologado por (contador(a) CRC):** {nome + CRC}
- **Revisado por (advogado(a) OAB) — parte societária:** {nome + OAB}
- **Data:** {}
