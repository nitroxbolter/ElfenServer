# Sistemas do ElfenServer

Esta página reúne os principais sistemas extras que aparecem na configuração e no código do servidor. **Os switches abaixo vêm desativados em `config.lua.dist` salvo quando indicado.** A configuração real pode ser diferente.

## Caça e tarefas

### Task Board: Bounty Tasks e Weekly Tasks

Os módulos ficam em `data/scripts/network/task_board/`. Bounty Tasks oferecem seleção de criatura, níveis de dificuldade, rerolls, progresso de abates, recompensas e melhorias de talismã. Weekly Tasks combinam tarefas de abate e entrega, progresso semanal e recompensas. Há também uma Hunting Shop e suporte a Soulseals.

As ações usam protocolo de cliente customizado. `taskHuntingSystemEnabled` é o switch principal; `bountyTasksEnabled` e `weeklyTasksEnabled` dependem dele. O fluxo exige um cliente compatível com AstraClient/OTCv8.

### Task Hunting

É um módulo distinto do Task Board, com slots de caça, listas de criaturas, raridade, wildcards, rerolls e resgate de recompensas. Seu script registra estado próprio no banco, incluindo a tabela `player_task_hunting`. Consulte `data/scripts/network/task_hunting/task_hunting.lua` e confirme suporte do cliente.

### Bestiary, charms e prey

O projeto inclui metadados Bestiary nas definições de monstros, charms, scripts de integração e suporte a prey. Os switches de exemplo `bestiarySystemEnabled` e `preySystemEnabled` estão como `false`. Echo Raid também depende do Bestiary.

## Progressão de criaturas e desafios

### Monster Level

Monstros podem ter faixa de nível definida nos dados. Quando ativado, o sistema aplica bônus por nível; o arquivo `data/scripts/monster_level_system/settings.lua` define bônus de exemplo de 1% por nível para dano e velocidade e 2% para vida, além de faixas de skull. O switch `monsterLevelEnabled` vem como `false`.

### Soulpit e Soulseals

Soulpit agrupa scripts da arena, entrada/saída e encontros com criaturas. `soulpitSystemEnabled` habilita a arena. Soulseals têm switch separado (`soulsealsSystemEnabled`) e dependem de uma fonte de pontos; o Task Board os conecta às Weekly Tasks quando esses módulos estão configurados.

### Echo Raid

Desafio especial iniciado por portal e vinculado ao Bestiary. O sistema vem desligado e exige `bestiarySystemEnabled = true`; detalhes estão em [Bosses e raids](Bosses_e_Raids.md).

## Equipamento e combate

| Sistema | Switch de exemplo | O que o código oferece |
|---|---|---|
| Forge | `forgeSystemEnabled` | Ações e suporte de forge para equipamentos |
| Imbuements | `imbuementSystemEnabled` | Imbuements, dados XML e integração com NPC |
| Weapon Proficiency | `weaponProficiencySystemEnabled` | Progresso de proficiência por arma, eventos e comandos administrativos |
| Augments | `augmentSystemEnabled` | Atributos/efeitos extras de itens, com valores base configuráveis |
| Wheel | `wheelSystemEnabled` | Suporte do sistema Wheel |
| Monk vocation | `monkVocationEnabled` | Conteúdo e suporte para a vocação Monk |
| Familiars | `familiarSystemEnabled` | Suporte a familiars |

Todos esses switches estão desativados no arquivo de exemplo. Antes de ativar um sistema, confira o conteúdo de itens, vocações, scripts, suporte do cliente e requisitos de banco de dados relacionados.

## Outros sistemas presentes

- **Market:** existe switch `marketSystemEnabled`; a disponibilidade depende da configuração e do cliente.
- **Game Store:** a configuração de exemplo contém `gameStore = true`; o catálogo e serviço ficam em `data/store/` e `studio/src/store/`.
- **Character Bazaar:** switch `characterBazaarEnabled`, desativado no exemplo.
- **Monster Faction:** controle por `monsterFactionSystem`, desativado no exemplo.
- **Quick Loot e Auto Loot:** `enableQuickLoot` e opções de auto loot aparecem habilitadas no exemplo; suporte do cliente pode ser necessário para a interface gerenciada.

## Referência de configuração

Os nomes dos switches e pré-requisitos ficam documentados junto aos valores em `config.lua.dist`. Ao mudar um switch, siga os comentários do próprio arquivo: algumas opções precisam de reinicialização para registrar scripts, criaturas ou protocolos corretamente.
