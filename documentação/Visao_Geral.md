# Visão geral do servidor

Os números desta página foram lidos do `config.lua` local no workspace em 22/10/2026. A cópia pública `config.lua.dist` é um modelo e pode usar valores diferentes. No jogo, `!serverinfo` mostra os rates efetivos para o level/skill/magic do personagem.

## Progressão de experiência

O servidor usa estágios de XP por level (`experienceStages`); não há um único multiplicador plano. A configuração atual é:

| Level | Multiplicador de XP |
|---:|---:|
| 1–50 | x100 |
| 51–70 | x80 |
| 71–80 | x65 |
| 81–100 | x45 |
| 101–120 | x25 |
| 121–140 | x10 |
| 141–175 | x8 |
| 176–180 | x2 |
| 181–200 | x1,5 |
| 201–500 | x1 |

O XP exibido pode também incluir bônus individuais, stamina, eventos ou efeitos temporários. `!serverinfo` mostra separadamente os componentes de XP do personagem.

## Skills

`skillStages` aplica um multiplicador que diminui conforme o skill sobe. A configuração atual vale para skills de combate, shielding e fishing:

| Skill | Multiplicador |
|---:|---:|
| 1–30 | x113 |
| 31–40 | x98 |
| 41–50 | x83 |
| 51–60 | x68 |
| 61–70 | x60 |
| 71–80 | x38 |
| 81–90 | x23 |
| 91–100 | x15 |
| 101–110 | x3 |
| 111+ | x1 |

## Magic level

O estágio de `magicLevelStages` também diminui progressivamente:

| Magic level | Multiplicador |
|---:|---:|
| 0–50 | x38 |
| 51–70 | x35 |
| 71–80 | x23 |
| 81–100 | x15 |
| 101–110 | x3 |
| 111+ | x1 |

## Loot e respawn

| Rate | Valor atual | Observação |
|---|---:|---|
| Loot (`rateLoot`) | x2 | Multiplicador geral de loot; algumas criaturas/recompensas têm regras adicionais |
| Spawn (`rateSpawn`) | x1 | Base normal; há ajuste de spawn conforme população online |

Use `!spawnrate` para ver o valor de spawn aplicado naquele momento. As taxas do mapa também podem depender de `spawnMultiplier` e da configuração de spawn.

## PvP

O mundo está configurado como `pvp`. O PZ lock está em 60 segundos e o white skull em 15 minutos. A configuração atual de frags define 15 kills ativos para red skull, 50 para black skull e expiração de frags em uma janela de 24 horas. Mais detalhes: [PvP e frags](PvP_e_Frags.md).

## Como consultar os valores no jogo

- `!serverinfo` — XP, skill, magic e loot para seu personagem.
- `!spawnrate` — spawn rate atual e população online.
- `!frags` — status de skull/frags.

Os valores desta página não substituem a configuração efetivamente carregada pelo processo. Se `config.lua` for alterado, atualize esta referência para manter a wiki alinhada.
