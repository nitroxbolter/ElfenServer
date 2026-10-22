# Instalação e configuração

Este guia descreve a estrutura de build existente no repositório. Consulte também as instruções atualizadas em `build.sh --help` e os comentários de `config.lua.dist`.

Para um resumo pronto de comandos e exemplos de build Linux, consulte [Comandos e compilação](Comandos.md).

## Requisitos gerais

- CMake 3.20 ou superior e um compilador C++ compatível.
- Ninja para os presets de build padrão.
- vcpkg para o preset `vcpkg`, com `VCPKG_ROOT` apontando para sua instalação.
- MariaDB/MySQL para persistência do servidor.
- Um cliente compatível com o protocolo e com os recursos customizados que você pretende ativar.

As dependências C++ são declaradas em `vcpkg.json`; `vcpkg-configuration.json` define a configuração de dependências. O script `build.sh` oferece um fluxo assistido para Linux/WSL e apresenta opções próprias.

## Compilar

### Linux/WSL

```bash
./build.sh --help
```

Use as opções exibidas para escolher plataforma, idioma e diretório de build. O script prepara dependências e compila; a instalação automática de pacotes pode exigir permissões administrativas.

### CMake com vcpkg

Com CMake, Ninja, vcpkg e as dependências configurados:

```bash
cmake --preset vcpkg
cmake --build --preset vcpkg
```

Outros presets estão listados em `CMakePresets.json`, incluindo configurações de release portátil, ASan, Valgrind e benchmarks. Confira as variáveis de cada preset antes de usá-lo.

## Configurar banco e servidor

1. Crie uma cópia local de `config.lua.dist` chamada `config.lua`.
2. Configure endereço de bind, portas, nome/MOTD, credenciais e nome do banco conforme seu ambiente.
3. Crie o banco MariaDB/MySQL e importe `schema.sql`.
4. Aplique migrations de `data/migrations/` quando o procedimento de atualização do projeto pedir.
5. Prepare o arquivo de chave esperado pelo servidor, mantendo segredos e chaves privadas fora do Git.
6. Configure o cliente e os dados de mapa necessários para sua instalação.

As portas padrão do arquivo de exemplo são 7171 para login/status e 7172 para jogo. O endereço padrão é local (`127.0.0.1`); não o exponha em produção sem configurar bind, firewall e DNS adequadamente.

O `start.sh` espera que o binário `./tfs` já exista. Ele inicia o servidor pelo fluxo de supervisão do script; para opções de deploy e caminhos de saída do build, confira `deploy.sh` e `build.sh`.

## Ativar sistemas opcionais

Use `config.lua.dist` como referência e altere somente o `config.lua` local. A maioria dos sistemas customizados está desligada no exemplo. Consulte [Sistemas](Sistemas.md) e [Battle Pass](Battle_Pass.md) para pré-requisitos de cliente e dependências entre switches. Não copie configuração de produção para o repositório.

## Diretórios importantes

| Caminho | Finalidade |
|---|---|
| `data/scripts/` | Scripts e módulos Lua |
| `data/monsters/` | Definições de criaturas |
| `data/raids/` | Definições de raids e spawns |
| `data/migrations/` | Atualizações incrementais de dados |
| `studio/src/` | Código C++ |
| `schema.sql` | Estrutura inicial do banco |
| `config.lua.dist` | Modelo de configuração, sem personalizações locais |
