# ElfenServer

Servidor de Tibia baseado em TFS 1.8 para protocolo 8.60, com código C++, conteúdo em Lua e sistemas opcionais de progressão. Este repositório inclui o motor do servidor, scripts e dados do jogo, configuração de exemplo, schema SQL e ferramentas de build.

> **Atenção:** vários sistemas customizados existem no código, mas vêm desativados no `config.lua.dist`. A disponibilidade no servidor em execução depende da configuração aplicada e, em alguns casos, de um cliente compatível.

## Comece por aqui

- [Wiki do ElfenServer](documentação/INDEX.md)
- [Battle Pass](documentação/Battle_Pass.md)
- [Bosses, raids e desafios](documentação/Bosses_e_Raids.md)
- [Sistemas do servidor](documentação/Sistemas.md)
- [Build, instalação e configuração](documentação/Instalacao_e_Config.md)

## O que existe no projeto

- **Conteúdo de criaturas:** centenas de monstros e uma coleção de bosses, raids e encontros de quests em `data/monsters/`.
- **Battle Pass sazonal:** missões diárias e gerais, trilhas de recompensa gratuita/Deluxe e loja sazonal.
- **Progressão de caça:** task hunting, bounty tasks, weekly tasks, bestiary/bosstiary e sistema de nível de monstros.
- **Sistemas de equipamento:** forge, imbuements, weapon proficiency e augments.
- **Desafios adicionais:** Echo Raid e Soulpit, além de sistemas como prey, wheel e familiars.
- **Base técnica:** servidor C++, scripts Lua, MariaDB/MySQL e presets CMake/vcpkg.

Os recursos e suas dependências estão descritos na [wiki](documentação/INDEX.md). A lista de switches e valores iniciais está em [`config.lua.dist`](config.lua.dist).

## Estrutura

```text
ElfenServer/
├── data/             Scripts Lua, monstros, NPCs, mapas e dados do jogo
├── studio/           Código C++ do servidor e testes do projeto
├── tools/            Scripts de build, análise e manutenção
├── documentação/     Wiki do projeto em português
├── config.lua.dist   Exemplo de configuração local
├── schema.sql        Schema inicial do banco de dados
└── CMakePresets.json Presets de compilação
```

## Build e execução

O fluxo de compilação suportado e os passos de configuração estão em [Instalação e configuração](documentação/Instalacao_e_Config.md). Em Linux/WSL, o projeto também oferece o assistente `build.sh`; consulte `./build.sh --help` antes de escolher as opções.

## Documentação

Acesse o [índice da wiki](documentação/INDEX.md) para guias de gameplay e referências técnicas. As páginas descrevem o comportamento encontrado nos arquivos do repositório; números, recompensas e disponibilidade podem mudar quando o conteúdo ou `config.lua` forem alterados.

## Créditos e licença

Consulte [`AUTHORS`](AUTHORS) e [`LICENSE`](LICENSE).
