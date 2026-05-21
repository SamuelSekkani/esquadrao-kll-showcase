# ClickUp Custom Fields — Setup manual (UI)

> [!warning] Por que manual
> O MCP `mcp__clickup__*` não expõe endpoint de criação de custom fields (só leitura via `clickup_get_custom_fields`). A criação precisa ser feita pela UI do ClickUp. Após criar, rode o comando de validação no final deste arquivo para capturar os IDs reais.

## Contexto

- **Workspace:** `90132972793`
- **Space:** `901313811148` — *Esquadrão KLL Operação*
- **Folder onde criar os fields:** `901318254254` — *Squads*
- **Escopo de criação:** os 8 fields devem ser criados **no nível do Folder "Squads"**. As 8 lists herdam automaticamente. Não crie por list — vira 64 fields duplicados sem ganho.

## Caminho UI para criar fields no Folder

```
ClickUp (sidebar)
  → Workspace
  → Space "Esquadrão KLL Operação"
    → Folder "Squads"
      → clique no ícone "..." ao lado do nome do folder
      → Personalizar (Customize) > Custom Fields
      → "+ Add Field" (Adicionar Campo)
```

Alternativa visual: abra qualquer uma das 8 lists (ex.: Marketing) → Settings (engrenagem) → Custom Fields → **Manage at Folder level** (se aparecer essa opção, o ClickUp já reconhece que vai herdar pra todas).

> [!info] Importante
> O ClickUp pode pedir confirmação tipo "Aplicar este field a todas as lists deste folder?" — responda **Sim**. Se aparecer "criar como list-level field", é o caminho errado — volte e crie no folder.

---

## Os 8 custom fields

Crie nesta ordem (a ordem aparece na UI das tasks):

### 1. Cliente

- **Nome (copia/cola):** `Cliente`
- **Tipo (Field Type):** Short text (Texto curto)
- **Required:** ❌ não
- **Default:** (vazio)
- **Descrição opcional:** "Nome do cliente — slug ou nome canônico"

### 2. Tipo de Demanda

- **Nome:** `Tipo de Demanda`
- **Tipo:** Short text (Texto curto)
- **Required:** ❌
- **Descrição:** "Descreve o pedido (ex.: 'Carrossel IG', 'Relatório DRE mensal')"

### 3. SLA

- **Nome:** `SLA`
- **Tipo:** Date (Data)
- **Required:** ❌
- **Default:** (vazio)
- **Descrição:** "Deadline da entrega ao cliente"

### 4. Prioridade

- **Nome:** `Prioridade`
- **Tipo:** Dropdown (Menu suspenso) — **Single select**
- **Opções na ordem:**
  | Opção | Cor sugerida |
  |---|---|
  | Baixa | Cinza |
  | Média | Azul |
  | Alta | Laranja |
  | Urgente | Vermelho |
- **Default:** sem default
- **Descrição:** "Prioridade do pedido — preenchida pelo triagem inicial"

### 5. Agente Responsável

- **Nome:** `Agente Responsável`
- **Tipo:** Short text (Texto curto)
- **Required:** ❌
- **Descrição:** "Handle do agente L2 que está executando (ex.: `mkt-copy`)"

### 6. Output Path

- **Nome:** `Output Path`
- **Tipo:** Short text (Texto curto)
- **Required:** ❌
- **Descrição:** "Caminho do output no Drive/Cerebelo (ex.: `Drive/{cliente}/marketing/...`)"

### 7. Notas de Revisão

- **Nome:** `Notas de Revisão`
- **Tipo:** Text Area (Área de texto / Long text)
- **Required:** ❌
- **Descrição:** "Feedback do humano no gate (Leonardo) — usado pelo @qa para iterar"

### 8. Etapa a Refazer

- **Nome:** `Etapa a Refazer`
- **Tipo:** Dropdown (Menu suspenso) — **Single select**
- **Opções na ordem:**
  | Opção | Cor sugerida | Default |
  |---|---|---|
  | nenhuma | Cinza | ✅ default |
  | Briefing | Azul claro | — |
  | Pesquisa | Roxo | — |
  | Execução | Laranja | — |
  | QA | Amarelo | — |
  | Tudo | Vermelho | — |
- **Descrição:** "Quando o humano reprova, indica a partir de qual etapa refazer"

---

## REGRA UI CRÍTICA — para CADA um dos 8 fields

Após salvar o field, abra a configuração avançada do field e **DESATIVAR** as 3 opções abaixo:

```
☐ Preencher automaticamente quando as tarefas são criadas
   (Auto-fill on task creation)

☐ Atualizar automaticamente quando as tarefas mudarem
   (Auto-update on task change)

☐ Preencher tarefas existentes automaticamente
   (Auto-fill existing tasks)
```

**Por quê:** o `@kll-master` é quem deve setar valores nas tasks — auto-fill do ClickUp introduz ghost-writes que conflitam com o princípio P1 (ClickUp é estado, agentes escrevem o estado).

---

## Validação após criação manual

Quando os 8 fields estiverem criados, rode no terminal (a partir da raiz do projeto):

```powershell
# PowerShell — validação dos custom fields no Folder Squads
Write-Output "Capturando custom fields do Folder Squads (901318254254)..."

# Esta validação será disparada via MCP pelo Claude na sessão seguinte.
# Comando equivalente que o agente roda:
#   mcp__clickup__clickup_get_custom_fields(folder_id="901318254254")
#
# Resultado esperado: array com 8 fields:
#   Cliente, Tipo de Demanda, SLA, Prioridade,
#   Agente Responsável, Output Path, Notas de Revisão, Etapa a Refazer
#
# Cada um com id, name, type, type_config (opções de dropdown).

Write-Output "Quando terminar os 8 fields na UI, abra o Claude e peça:"
Write-Output "  'Roda a validação dos custom fields da Fase 2'"
Write-Output "Vou capturar os IDs e popular Cerebelo/_Sistema/clickup-schema.md"
```

Comando que o Claude executará via MCP na próxima sessão:

```text
mcp__clickup__clickup_get_custom_fields(folder_id="901318254254")
```

---

## Checklist humano

- [ ] Abri o Folder "Squads" no ClickUp
- [ ] Criei field 1: Cliente (Short text)
- [ ] Criei field 2: Tipo de Demanda (Short text)
- [ ] Criei field 3: SLA (Date)
- [ ] Criei field 4: Prioridade (Dropdown, 4 opções)
- [ ] Criei field 5: Agente Responsável (Short text)
- [ ] Criei field 6: Output Path (Short text)
- [ ] Criei field 7: Notas de Revisão (Text Area)
- [ ] Criei field 8: Etapa a Refazer (Dropdown, 6 opções, default = nenhuma)
- [ ] Em CADA field, desativei as 3 opções de auto-fill
- [ ] Confirmei que os fields aparecem em TODAS as 8 lists do folder Squads (Marketing → RPA)
- [ ] Avisei o Claude para rodar a validação MCP
