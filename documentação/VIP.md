# VIP / Premium

No código deste repositório, as vantagens chamadas de “VIP” são implementadas como **Premium Account** (`player:isPremium()`); não encontrei um sistema separado de VIP com duração, grupo ou storage próprios. Esta página documenta os benefícios Premium já identificados e separa o que é acesso geral do Battle Pass.

## Vantagens Premium presentes

| Vantagem | Como funciona no código |
|---|---|
| Comprar casas | `!buyhouse` e `!buygh` verificam Premium. O config atual pede level 150 e define preço por sqm de 1.000 gold. |
| Regenerar descansando | O uso de cama para regeneração offline exige Premium e estar em Protection Zone. É acesso à regeneração durante o descanso, não um multiplicador geral de HP/MP. |
| Outfits e montarias Premium | Outfits/montarias marcados como premium só podem ser desbloqueados/usados por uma conta Premium. Isso não torna todos os outfits exclusivos. |
| Mais espaço de AutoLoot | O modelo define 5 itens para Free e 10 para Premium; o AutoLoot também descreve páginas VIP adicionais conforme o cliente/sistema. |
| Criar ofertas no Market | `premiumToCreateMarketOffer = true` no config atual exige Premium para criar uma oferta. |
| Lista VIP maior | O exemplo de configuração reserva 20 entradas para Free e 100 para Premium, salvo limite próprio do grupo. |

## Casas

Para comprar uma casa normal, fique diante da porta e use `!buyhouse`. Para guildhall, o comando é `!buygh` e o personagem precisa cumprir os requisitos de guilda. Ambos exigem Premium no script atual; o jogador também precisa atingir o level configurado, ter saldo e a casa estar livre.

No `config.lua` atual, `houseLevel = 150`, `housePriceEachSQM = 1000` e `houseRentPeriod = "never"`. A regra de level/preço é configurável; o requisito Premium está definido nos scripts de compra.

## Regeneração

Premium habilita o repouso em cama em Protection Zone e o cálculo de recuperação offline. A taxa base de cama está no C++ (`studio/src/bed.cpp`); não é um bônus geral contínuo ativo enquanto o personagem joga. Poções, comidas, stamina e recompensas temporárias são sistemas separados.

## Outfits

O servidor já verifica a flag premium nos outfits e montarias cadastrados. Acesso depende de como cada outfit foi marcado nos dados; não significa que todo outfit do jogo seja exclusivo de VIP.

## Battle Pass

O `config.lua` local está com `battlePassSystemEnabled = true`. O Battle Pass exige cliente Astra compatível, level mínimo 8 e vocação. A checagem de elegibilidade não exige `player:isPremium()`: portanto o sistema fica disponível a todos os personagens elegíveis quando está habilitado. A trilha **Deluxe** é uma compra separada dentro do próprio Battle Pass, não um benefício automático da conta Premium. Veja [Battle Pass](Battle_Pass.md).

## Como obter Premium

O script registra `!buypremium`: no código atual ele oferece 90 dias por 10.000 gold quando Premium grátis não está habilitado. `freePremium` está como `false` no `config.lua` deste workspace. As regras comerciais devem ser revisadas antes de divulgar ou alterar valores.

## Referências no código

- `data/scripts/talkactions/player/house_system/buyhouse.lua` e `buygh.lua` — requisito para casas.
- `studio/src/bed.cpp` — uso da cama e regeneração offline.
- `studio/src/player.cpp` — verificações de Premium para outfits, montarias e limites.
- `data/scripts/talkactions/player/shop_system/buyprem.lua` — compra de Premium.
- `config.lua` / `config.lua.dist` — limites, Market, casas e Premium grátis.
