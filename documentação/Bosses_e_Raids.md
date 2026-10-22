# Bosses, raids e desafios

O conteúdo de criaturas está em `data/monsters/`. O repositório mantém definições separadas para bosses, raids e encontros de quests; cada arquivo Lua descreve o monstro, seus atributos, ataques e loot. A presença de uma definição não garante que o boss esteja acessível em uma rota específica ou que uma raid esteja agendada.

## Catálogo no repositório

Na revisão desta página, existem **109 arquivos** em `data/monsters/bosses/`, **106 definições em pastas de bosses de quests**, **55 arquivos** em `data/monsters/raids/` e **45 diretórios de quests** em `data/monsters/quests/`. Os totais contam arquivos/diretórios do repositório, não uma lista de encontros confirmados em produção. A [lista completa de bosses, bosses de quests e criaturas de raid](Catalogo_Bosses.md) aponta para cada definição Lua.

Alguns nomes encontrados no catálogo de bosses incluem Ahau, Bakragore, Ferumbras, Ghazbaran, Morgaroth, Orshabaal, Vemiath e Zushuka. Entre as criaturas usadas em raids estão Arachnir the Ancient One, Ferumbras, Ghazbaran, Morgaroth, Orshabaal e Zulazza the Corruptor. Os arquivos homônimos nos diretórios de monstros são a fonte dos atributos e ataques.

## Onde procurar

| Conteúdo | Diretório |
|---|---|
| Bosses | `data/monsters/bosses/` |
| Criaturas de raids | `data/monsters/raids/` |
| Bosses e criaturas de quests | `data/monsters/quests/<quest>/` |
| Agendamento/definições de raids | `data/raids/` |
| Funções reutilizáveis para alavancas de boss | `data/lib/functions/boss_lever.lua` |
| Sistema de Echo Raid | `data/scripts/echo/`, `studio/src/echo_raid.*` |

Raids existentes em `data/raids/` incluem definições XML e arquivos de spawn. Consulte esses arquivos para horários, condições e criaturas; não presuma que todo arquivo de monstro está ligado a uma raid ativa.

## Bosstiary e recompensas

O sistema de bosstiary/bestiary tem suporte nos dados e no servidor. Os arquivos de criaturas podem trazer metadados como `bosstiary`, `bossRaceId`, `bossRace` e `rewardBoss`. O bônus de criatura destacada também possui parâmetros próprios em `config.lua.dist`, como `boostedBossLootBonus` e `boostedBossKillBonus`.

## Echo Raid

Echo Raid é um encontro opcional ativado por portal e integrado ao Bestiary. O bootstrap em `data/scripts/echo/echo_startup.lua` retorna sem iniciar o sistema quando Echo Raid ou Bestiary estão desativados.

| Chave | Valor de exemplo | Efeito |
|---|---:|---|
| `bestiarySystemEnabled` | `false` | Carrega o suporte a Bestiary |
| `echoRaidSystemEnabled` | `false` | Habilita Echo Raid; requer Bestiary |
| `echoRaidPortalSpawnNumerator` | `100` | Numerador da chance configurada |
| `echoRaidPortalSpawnDenominator` | `200000` | Denominador; juntos, os valores padrão representam 0,05% |

Altere os valores somente depois de revisar o balanceamento desejado. O código do sistema está em `studio/src/echo_raid.cpp` e nos scripts Lua em `data/scripts/echo/`.

## Como adicionar ou ajustar um boss

1. Edite ou crie a definição Lua na pasta de conteúdo apropriada.
2. Confira nome, vida, experiência, resistências, ataques, loot e metadados de Bestiary/Bosstiary.
3. Se o encontro depender de alavanca, spawn ou raid, confira também os scripts e XML correspondentes.
4. Verifique o registro/carregamento de monstros e teste no ambiente de desenvolvimento antes de publicar.

Esta página é um mapa do conteúdo; mecânicas específicas, requisitos de quest, horários e loot devem ser lidos no arquivo do boss e no script que inicia o encontro.
