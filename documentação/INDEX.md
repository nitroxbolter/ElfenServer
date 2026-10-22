# Wiki do ElfenServer

Índice da documentação do servidor. As páginas distinguem **código/conteúdo presente** de **sistema habilitado**: opções em `config.lua.dist` que estão como `false` precisam ser ativadas na configuração real do servidor.

## Gameplay e progressão

| Página | Conteúdo |
|---|---|
| [Battle Pass](Battle_Pass.md) | Temporadas, missões, trilhas de recompensa, loja e configuração |
| [Bosses e raids](Bosses_e_Raids.md) | Catálogo de bosses, raids, bosses de quests e Echo Raid |
| [Sistemas](Sistemas.md) | Task Board, bestiary, monster level, forge, imbuements e demais sistemas customizados |

## Administração e desenvolvimento

| Página | Conteúdo |
|---|---|
| [Instalação e configuração](Instalacao_e_Config.md) | Requisitos, build, banco de dados e opções de configuração |

## Como ler esta wiki

- **Código presente** significa que existem scripts, dados ou suporte C++ no repositório.
- **Ativo por padrão** é indicado somente quando confirmado no `config.lua.dist`; o `config.lua` local pode ter valores diferentes.
- Alguns recursos dependem do AstraClient/OTCv8 ou de suporte do cliente. Isso é informado na página do sistema.
- Caminhos de arquivos são relativos à raiz do repositório. O conteúdo pode mudar; consulte o código vinculado para os valores atuais.

## Mapa rápido do código

| Área | Caminho |
|---|---|
| Configuração de exemplo | `config.lua.dist` |
| Scripts e eventos Lua | `data/scripts/` |
| Definições de monstros | `data/monsters/` |
| Dados e migrations SQL | `schema.sql`, `data/migrations/` |
| Código C++ | `studio/src/` |
| Presets CMake | `CMakePresets.json` |
