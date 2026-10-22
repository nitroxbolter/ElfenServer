# Battle Pass

O Battle Pass é um sistema sazonal com missões de caça, progresso por pontos, recompensas por etapa e uma loja própria. A implementação principal está em `data/scripts/network/battlepass/battlepass.lua`; os dados da temporada e as recompensas ficam em `data/scripts/lib/reward_battlepass.lua`.

## Disponibilidade

- O `config.lua` local deste workspace está com `battlePassSystemEnabled = true`; o arquivo modelo `config.lua.dist` mantém o padrão `false`.
- A interface usa protocolo customizado e o script só atende jogadores com AstraClient compatível.
- A configuração da temporada exige nível mínimo 8 e vocação (`minimumLevel = 8`, `requireVocation = true`).
- Para aparecer em jogo, habilite o sistema na configuração do servidor, confira o cliente e reinicie/recarregue os scripts conforme o fluxo de operação.

## Como progride

1. O personagem elegível abre a interface do Battle Pass no cliente compatível e recebe missões diárias e missões gerais da temporada.
2. Abates compatíveis avançam o progresso; o código compara o nome da criatura com os alvos definidos em `reward_battlepass.lua`.
3. Ao completar uma missão, o jogador resgata os pontos da missão.
4. Os pontos avançam a trilha de recompensas. O jogador precisa resgatar cada recompensa disponível.
5. Ao terminar a trilha, missões concluídas podem gerar pontos da loja sazonal.

Há conjuntos de missões **Free** e **Deluxe** para o diário, além de missões gerais liberadas por semana e divididas em tiers bronze, silver e gold. Um reroll diário pode trocar uma missão elegível; a implementação calcula o custo de ouro a partir do nível do jogador.

## Valores da temporada que acompanha o código

| Opção | Valor encontrado | Onde alterar |
|---|---:|---|
| ID da temporada | `season-02` | `BattlePassConfig.season.id` |
| Duração | 35 dias | `BattlePassConfig.season.durationDays` |
| Reinício diário | 10:00, horário local do processo | `BattlePassConfig.season.resetHour` |
| Pontos por etapa | 80 | `BattlePassConfig.season.pointsPerStep` |
| Máximo da trilha | 50 etapas | `battlePassRewardMaxStep` em `config.lua` |
| Desbloqueio da loja | etapa 50 | `battlePassShopUnlockStep` em `config.lua` |
| Mínimo para participar | nível 8 e vocação | `BattlePassConfig.requirements` |

Os limites da trilha e da loja são configuráveis em `config.lua`; o exemplo (`config.lua.dist`) define 50 para ambos. A trilha inclui recompensas Free e Deluxe. Os tipos cadastrados abrangem itens, montarias, outfits, charms, prey, bônus temporários de XP/regeneração/skill e outros itens de progressão. Veja o catálogo completo diretamente em `reward_battlepass.lua`.

## Loja sazonal

A temporada define catálogo e preços em `BattlePassConfig.shop.items`. O código atual inclui montarias, itens de treino, extensões de stamina, prey wildcards, charm points e outfit. Após concluir a trilha, missões podem acumular shop points; confira o texto de cada missão e as regras na implementação antes de ajustar a economia.

## Operação da temporada

Um Game Master com acesso pode usar a talkaction `/battlepass`:

| Comando | Uso |
|---|---|
| Ver temporada | `/battlepass status` |
| Iniciar uma nova temporada | `/battlepass newseason` |
| Sincronizar ou reiniciar progresso | `/battlepass sync <jogador>` ou `/battlepass reset <jogador>` |
| Ferramentas de loja/teste | consulte a mensagem de uso do comando no jogo |

Antes de abrir uma temporada, revise ID, datas, missões, catálogo e recompensas em `data/scripts/lib/reward_battlepass.lua`. A própria configuração recomenda atualizar os dados e então executar `/battlepass newseason`.

## Arquivos relacionados

- `data/scripts/lib/reward_battlepass.lua` — missões, temporada, loja e recompensas.
- `data/scripts/network/battlepass/battlepass.lua` — regras, progresso, resgates e comunicação com cliente.
- `data/scripts/network/battlepass/battlepass_double_skill.lua` — efeito de recompensa de Double Skill.
- `data/scripts/talkactions/gm/server/battlepass_season.lua` — comandos administrativos da temporada.
- `config.lua.dist` — switches e limites da trilha.
