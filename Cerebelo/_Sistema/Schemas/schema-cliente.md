---
type: schema
schema_id: cliente
versao: "1.0.0"
aplica_em:
  - "[[01-Clientes]]/*/CLIENTE"
mantido_por: "[[02-Squads/kll-gestao/Agentes/gest-process]]"
tags:
  - schema
  - sistema
  - cliente
---

# Schema C — Cliente

> [!info] Contexto
> A nota `01-Clientes/{slug-cliente}/CLIENTE.md` é o **pacote de contexto** carregado pelo `@mem-context-loader` em toda execução. Alimenta o Base [[00-Dashboard/Clientes]].

## Properties

```yaml
---
type: cliente
cliente_id: "slug-cliente"
nome_fantasia: ""
razao_social: ""
cnpj: ""
status: ativo
segmento: ""
porte: ""
data_inicio: 2026-05-15
servicos_contratados:
  - marketing
  - diagnostico
ponto_contato: ""
telegram_id: ""
clickup_folder_id: ""
gdrive_folder_id: ""
brand_color_primary: "#000000"
brand_color_secondary: "#FFFFFF"
tom_voz: ""
publico_alvo: ""
concorrentes:
  - ""
tags:
  - cliente
  - {segmento}
---
```

## Enums permitidos

| Property | Valores |
|---|---|
| `status` | `ativo`, `onboarding`, `pausado`, `encerrado` |
| `porte` | `micro`, `pequeno`, `medio`, `grande` |
| `servicos_contratados` | `marketing`, `diagnostico`, `gestao`, `juridico`, `contabil`, `tributario`, `ia`, `rpa` |

## Seções obrigatórias no corpo

A nota `CLIENTE.md` **deve** ter estes headers (anchors usados por `![[CLIENTE#header]]`):

```markdown
## tom_voz
## publico_alvo
## brand_color_primary
## brand_color_secondary
## historico
## restricoes
```

## Regras

> [!danger] Dados sensíveis
> `cnpj`, `cpf`, dados financeiros e bancários **devem** receber a tag `#sensivel`. Logs de agentes nunca incluem PII em texto livre — apenas wikilink para a seção isolada.

> [!warning] cliente_id é o slug do filesystem
> `cliente_id: "padaria-bom-pao"` ↔ pasta `01-Clientes/padaria-bom-pao/`. Mudar um sem o outro quebra todos os wikilinks.

## Backlinks

- [[00-Dashboard/Clientes]]
- [[06-Canvas/Onboarding-Cliente]]
- [[_Sistema/Templates-Notas/template-cliente]]
