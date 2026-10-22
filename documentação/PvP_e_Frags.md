# PvP, skulls e frags

Esta página registra os valores de `config.lua` atualmente presente no workspace. O arquivo distribuído como modelo pode ter outros defaults; confira a configuração da instância antes de aplicar estes números a outro servidor.

## Regras configuradas

| Opção | Valor atual | Significado |
|---|---:|---|
| `worldType` | `pvp` | Mundo PvP |
| `protectionLevel` | 1 | Nível mínimo de proteção contra ataques entre jogadores |
| `killsToRedSkull` | 15 | Limite configurado para red skull |
| `killsToBlackSkull` | 50 | Limite configurado para black skull |
| `timeToDecreaseFrags` | 24 horas | Janela usada para expirar frags |
| `whiteSkullTime` | 15 minutos | Duração do white skull |
| `pzLocked` | 60 segundos | Duração do PZ lock após ação que o aplique |
| `pzLockSkullAttacker` | `false` | Opção para aplicar skull/PZ lock ao atacante de PZ; desligada no config atual |
| `experienceByKillingPlayers` | `false` | XP por matar jogadores desativada |

Os limites de red/black skull referem-se aos frags ativos mantidos pelo servidor. O C++ controla os skulls e expiração; a talkaction `!frags` exibe o status do personagem e quanto falta para o próximo frag expirar.

## Consultar frags

No jogo, use:

```text
!frags
```

A janela mostra skull atual, tempo total do frag timer, frags ativos, previsão da próxima expiração e quantos kills faltam para red/black skull. Para ver o histórico de mortes de outro personagem, use `!deathlist <nome>`; esse comando não é o mesmo que a contagem de frags PvP.

## Ajustar as regras

Edite as opções de PvP em `config.lua` e reinicie/recarregue conforme o comportamento do servidor. A documentação não recomenda alterar thresholds sem considerar o acúmulo e a expiração de frags. Para confirmar rates gerais, use `!serverinfo` ou veja [Visão geral do servidor](Visao_Geral.md).

## Código relacionado

- `config.lua` e `config.lua.dist` — mundo PvP, thresholds e timers.
- `data/scripts/talkactions/player/player_info/frags.lua` — comando `!frags`.
- `studio/src/player.cpp` e `studio/src/combat.cpp` — regras de combate/skulls.
