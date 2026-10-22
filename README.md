<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=12,18,24&height=220&section=header&text=🧝%20ElfenServer&fontSize=55&fontColor=fff&animation=twinkling&fontAlignY=40&desc=Servidor%20Customizado%20de%20Tibia&descAlignY=62&descSize=20" width="100%"/>

<br/>

[![Servidor](https://img.shields.io/badge/🎮%20Servidor-ElfenServer-7455A5?style=for-the-badge)](.)
[![Base](https://img.shields.io/badge/⚔️%20Base-TFS%201.8-3F51B5?style=for-the-badge)](.)
[![Protocolo](https://img.shields.io/badge/🛡️%20Protocolo-8.60-DF4B62?style=for-the-badge)](.)

<br/>

[![Lua](https://img.shields.io/badge/Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white)](https://lua.org)
[![C++](https://img.shields.io/badge/C%2B%2B-00599C?style=for-the-badge&logo=cplusplus&logoColor=white)](https://isocpp.org)
[![CMake](https://img.shields.io/badge/CMake-064F8C?style=for-the-badge&logo=cmake&logoColor=white)](https://cmake.org)
[![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white)](https://mariadb.org)
[![vcpkg](https://img.shields.io/badge/vcpkg-1464A5?style=for-the-badge)](https://vcpkg.io)

</div>

---

## 📋 Índice

<div align="center">

| 🐉 Bosses & Sistemas | 🎮 Gameplay | ⚙️ Infra | 📚 Documentação |
|:---:|:---:|:---:|:---:|
| [Lista completa de bosses](documentação/Catalogo_Bosses.md) | [Battle Pass](documentação/Battle_Pass.md) | [Build Linux](documentação/Comandos.md#compilar-no-linux) | [Wiki completa](documentação/INDEX.md) |
| [Bosses e Raids](documentação/Bosses_e_Raids.md) | [PvP e Frags](documentação/PvP_e_Frags.md) | [Visão geral e rates](documentação/Visao_Geral.md) | [Comandos](documentação/Comandos.md) |
| [Task Board](documentação/Sistemas.md#caça-e-tarefas) | [VIP / Premium](documentação/VIP.md) | [Instalação](documentação/Instalacao_e_Config.md) | [Sistemas](documentação/Sistemas.md) |
| [Echo Raid](documentação/Bosses_e_Raids.md#echo-raid) | [Bestiary & Prey](documentação/Sistemas.md#bestiary-charms-e-prey) | [Estrutura do projeto](#-estrutura-do-projeto) | [Build & Deploy](documentação/Instalacao_e_Config.md) |

</div>

---

## 📚 Documentação Completa

<div align="center">

| 📘 Documento | 📘 Documento |
|:---:|:---:|
| [Bosses, Raids e desafios](documentação/Bosses_e_Raids.md) | [Battle Pass](documentação/Battle_Pass.md) |
| [Catálogo completo de bosses](documentação/Catalogo_Bosses.md) | [PvP e frags](documentação/PvP_e_Frags.md) |
| [Visão geral: rates e progressão](documentação/Visao_Geral.md) | [VIP / Premium](documentação/VIP.md) |
| [Comandos e build Linux](documentação/Comandos.md) | [Sistemas do servidor](documentação/Sistemas.md) |
| [Instalação e configuração](documentação/Instalacao_e_Config.md) | [Índice da Wiki](documentação/INDEX.md) |

</div>

---

## 🧭 Loop principal do servidor

```mermaid
flowchart LR
    A[Entrar no mundo] --> B[Explorar hunts e quests]
    B --> C[Enfrentar monstros e bosses]
    C --> D[Ganhar loot e progresso]
    D --> E[Completar tasks e missões]
    E --> F[Avançar no Battle Pass]
    F --> G[Melhorar equipamentos e habilidades]
    G --> B
```

---

## ✨ Sistemas e configuração

O projeto inclui conteúdo de bosses e raids, Battle Pass sazonal, sistemas de caça e progressão de criaturas, além de recursos de equipamento como forge, imbuements, proficiency e augments. Consulte a [wiki](documentação/INDEX.md) para detalhes e caminhos do código.

> **Importante:** a presença de scripts no repositório não significa que o sistema está habilitado no servidor. A maioria dos recursos opcionais vem desligada em `config.lua.dist`; alguns também dependem de cliente compatível. Confirme as opções no `config.lua` usado pela sua instalação.

| Área | Exemplos no projeto | Referência |
|:---|:---|:---|
| Bosses e encontros | Bosses, raids, bosses de quests e Echo Raid | [Bosses e Raids](documentação/Bosses_e_Raids.md) |
| Progressão | Battle Pass, Bounty Tasks, Weekly Tasks e Task Hunting | [Battle Pass](documentação/Battle_Pass.md) · [Sistemas](documentação/Sistemas.md) |
| Criaturas | Bestiary, Bosstiary, prey e Monster Level | [Sistemas](documentação/Sistemas.md) |
| Equipamentos | Forge, imbuements, weapon proficiency e augments | [Sistemas](documentação/Sistemas.md#equipamento-e-combate) |
| Desafios | Soulpit, Soulseals e Echo Raid | [Sistemas](documentação/Sistemas.md#progressão-de-criaturas-e-desafios) |

---

## ⚙️ Configuração padrão

Os valores abaixo são os do arquivo de exemplo `config.lua.dist`; a configuração local pode ser diferente.

| Opção | Valor de exemplo |
|:---|:---|
| Arquivo de configuração | `config.lua` (criado a partir de `config.lua.dist`) |
| Tipo de mundo | PvP |
| Endereço local | `127.0.0.1` |
| Porta de login/status | `7171` |
| Porta de jogo | `7172` |
| Battle Pass | Desativado por padrão |
| Task Hunting / Bounty / Weekly | Desativados por padrão |
| Bestiary / Echo Raid | Desativados por padrão |

Veja [Instalação e configuração](documentação/Instalacao_e_Config.md) antes de colocar o servidor em operação.

---

## 🏗️ Build & Deploy

O repositório traz presets CMake/vcpkg e um assistente de build para Linux/WSL. Com CMake, Ninja e `VCPKG_ROOT` configurados:

```bash
cmake --preset vcpkg
cmake --build --preset vcpkg
```

Para consultar o assistente Linux/WSL:

```bash
./build.sh --help
```

O `start.sh` inicia um binário `./tfs` já compilado. Consulte o guia de [instalação e configuração](documentação/Instalacao_e_Config.md) para banco de dados, dependências e opções de execução.

---

## 📂 Estrutura do projeto

```text
ElfenServer/
├── data/             Scripts Lua, monstros, NPCs, raids e conteúdo do jogo
├── studio/           Código C++ do servidor e testes
├── tools/            Build, análise estática e utilitários
├── documentação/     Wiki do projeto em português
├── config.lua.dist   Modelo de configuração
├── schema.sql        Schema inicial do banco de dados
└── CMakePresets.json Presets de compilação
```

---

## 🤝 Créditos & Licença

Consulte [`AUTHORS`](AUTHORS) e [`LICENSE`](LICENSE).

<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=12,18,24&height=100&section=footer" width="100%"/>

</div>
