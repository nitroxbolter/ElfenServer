# Comandos e compilação

Esta página reúne os principais comandos de jogador e os comandos de compilação. A lista exibida por `!commands` no jogo é a referência final para cada personagem: ela muda de acordo com o grupo, scripts carregados e configuração do servidor.

## Comandos de informação

| Comando | O que faz |
|---|---|
| `!commands` ou `/commands` | Abre a lista de comandos disponíveis para sua conta |
| `!serverinfo` | Mostra os rates de XP, skills, magic e loot aplicáveis ao personagem |
| `!frags` | Mostra skull, frags ativas e tempos restantes |
| `!deathlist <personagem>` | Mostra o histórico de mortes do personagem informado |
| `!online` ou `/online` | Lista os jogadores online que você pode ver |
| `!uptime` | Informa há quanto tempo o servidor está ligado |
| `!spawnrate` | Mostra o spawn rate atual e a quantidade de jogadores online |
| `!rank <tipo>` | Consulta ranking; tipos incluem level/exp, magic, balance, skills e frags |

## Utilidades e progressão

| Comando | O que faz |
|---|---|
| `!autoloot` ou `/autoloot` | Abre ajuda/estado do AutoLoot; opções incluem `on`, `off`, `list`, `clear` e `gold` |
| `!quickloot on/off` | Liga ou desliga QuickLoot |
| `!bless` ou `/bless` | Compra as cinco blessings por 100.000 gold, se estiverem faltando |
| `!buypremium` | Compra 90 dias de Premium por 10.000 gold quando Premium grátis está desligado |
| `!dailyexercise` | Resgata o exercício diário se o cooldown de 24 horas terminou |
| `!storeinbox`, `!sinbox` ou `!inbox` | Abre o Store Inbox |
| `!promotion` | Consulta ou solicita promoção de vocação, conforme requisitos do script |
| `!chain` / `!cleave` | Consulta ou usa os sistemas de chain e cleave |
| `!harmony` | Mostra informações de harmony |
| `!changesex` | Altera o sexo do personagem conforme as regras do script |
| `!buy ...` | Comando de compra de itens configurados, incluindo Gold Pouch |
| `!cast` | Abre ou administra o cast do personagem |
| `!emotespells` | Consulta/ajusta informações de emote spells |
| `!findinfluenced` ou `/findinfluenced` | Procura criatura influenced conforme os parâmetros do script |
| `!token` | Consulta ou utiliza o sistema de token |
| `!reward` | Resgata a recompensa de exercício quando disponível |
| `/expcolor` | Ajusta a cor do texto de experiência |
| `/healthdisplay`, `/healthreal`, `/healthpercent` | Configura como exibir a vida |

## Casas e guildas

| Comando | O que faz |
|---|---|
| `!buyhouse` | Compra a casa cuja porta você está olhando; requer Premium no script atual |
| `!buygh` | Compra uma guildhall para a guilda, se você cumprir os requisitos |
| `!sellhouse` | Inicia a venda/devolução da casa ou guildhall conforme as regras do script |
| `!leavehouse` | Sai/devolve uma casa conforme as regras do script |
| `!houseguest` | Administra convidados da casa |
| `!protecthouse` | Administra a proteção da casa |
| `!unwrap` | Desempacota itens aceitos pelo sistema de casas |
| `/balance` | Consulta saldo da guilda |
| `/guildbc` | Envia broadcast da guilda |
| `!guild` e `/gc` | Ajuda e funções do sistema de guildas |
| `/createguild`, `/disbandguild`, `/guildinvite` | Administração básica da guilda |
| `/guildleave`, `/guildkick`, `/guildpromote`, `/guilddemote` | Gerencia membros e cargos |
| `/guildnick`, `/renamerank`, `/guildmotd`, `/clearmotd` | Ajusta apelido, rank e mensagem da guilda |
| `/guildinfo`, `/guildmembers`, `/guildstatus`, `/guildonline`, `/guildstats`, `/guildinvites`, `/guildcancel`, `/guildhelp` | Informações e utilidades de guilda |
| `/war` | Comando do sistema de guerras de guilda |

Alguns comandos de casa e guilda exigem que o personagem seja dono, líder, vice-líder ou membro elegível. Consulte as mensagens do jogo para os argumentos aceitos.

## Comandos administrativos

Comandos de GM e God são filtrados por acesso e não aparecem para jogadores comuns. Entre as ferramentas existentes estão navegação/teleporte, spawn, controle de raids, moderação, reload/save/shutdown e administração do Battle Pass. Exemplos do Battle Pass:

```text
/battlepass status
/battlepass newseason
/battlepass sync <personagem>
/battlepass reset <personagem>
```

Use `!commands` com a conta administrativa para ver a lista compatível com seu grupo. Não execute ferramentas de manutenção em produção sem entender seu efeito.

## Compilar no Linux

O assistente `build.sh` prepara dependências e compila em distribuições suportadas. Primeiro consulte as opções:

```bash
./build.sh --help
```

Exemplo para Ubuntu 24.04, em português, com quatro jobs:

```bash
./build.sh --lang pt --ubuntu 24.04 --jobs 4
```

O instalador de dependências pode precisar de `sudo`. Também é possível preparar o ambiente separadamente e compilar sem a etapa de instalação:

```bash
./build.sh --lang pt --ubuntu 24.04 --skip-deps --jobs 4
```

Para compilar diretamente com CMake/vcpkg, instale/configure vcpkg e exporte `VCPKG_ROOT` antes:

```bash
export VCPKG_ROOT="$HOME/vcpkg"
cmake --preset vcpkg
cmake --build --preset vcpkg
```

O build Linux não substitui a configuração do banco, `config.lua`, chave e dados de mapa. Veja [Instalação e configuração](Instalacao_e_Config.md).

## Arquivos de referência

- Comandos de jogador: `data/scripts/talkactions/player/`
- Comandos de GM/God: `data/scripts/talkactions/gm/` e `data/scripts/talkactions/god/`
- Assistente Linux/WSL: `build.sh`
- Presets CMake: `CMakePresets.json`
