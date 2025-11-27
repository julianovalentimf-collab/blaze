# Base RP para FiveM (Estilo Cidade Alta)

Este projeto entrega uma base modular para iniciar uma cidade RP no FiveM inspirada em servidores como o Cidade Alta. A proposta é oferecer um ponto de partida opinado, com identidades persistentes, fluxo básico de spawn, comandos administrativos iniciais e integração pronta com **oxmysql** e **ox_lib**, permitindo que você foque nas mecânicas exclusivas da sua cidade.

## Principais recursos

- **Estrutura modular**: recursos organizados em pastas `[core]`, facilitando a adição de módulos `[jobs]`, `[ui]`, etc.
- **Persistência em banco**: camada server-side já preparada para MySQL/MariaDB via `oxmysql`.
- **Identidade & spawn**: criação automática de registro para novos jogadores, verificação de whitelists e ponto de spawn configurável.
- **Comandos administrativos**: exemplos (`/setjob`, `/bill`, `/dv`) ilustram como estruturar permissões e logs.
- **Localização**: sistema simples de traduções (`shared/locales.lua`).
- **Pronto para libs modernas**: carregamento opcional de `ox_lib` para notificações, context menus e callback handlers.

## Estrutura

```
fivem-base/
├─ database/
│  └─ schema.sql
├─ resources/
│  └─ [core]/
│     └─ rp_core/
│        ├─ fxmanifest.lua
│        ├─ config.lua
│        ├─ shared/
│        │  └─ locales.lua
│        ├─ client/
│        │  ├─ main.lua
│        │  └─ spawn.lua
│        └─ server/
│           ├─ main.lua
│           └─ commands.lua
├─ server.cfg
└─ .env.example
```

## Pré-requisitos

1. Última artifact do **FXServer** (Linux ou Windows) ou **txAdmin**.
2. Banco **MySQL/MariaDB** acessível.
3. Recursos externos:
   - [`oxmysql`](https://github.com/overextended/oxmysql)
   - [`ox_lib`](https://github.com/overextended/ox_lib) (opcional, mas recomendado)
   - `spawnmanager`, `sessionmanager`, `baseevents`, `mapmanager` (já inclusos no build padrão da CitizenFX).

## Passo a passo

1. **Clonar/copiar** esta pasta para dentro do diretório base do seu servidor (mesmo nível de `resources`).
2. **Instalar dependências**: coloque `oxmysql` e `ox_lib` dentro de `resources/[standalone]` ou equivalente.
3. **Banco de dados**:
   - Crie um database e execute `database/schema.sql`.
   - Copie `.env.example` para `.env` e ajuste as credenciais.
4. **Configuração**:
   - Revise `config.lua` (spawn, permissões, jobs padrão).
   - Ajuste `server.cfg` (slots, endpoints, recursos adicionais).
5. **Inicialização**:
   - Se usar txAdmin, adicione uma recipe custom apontando para `server.cfg`.
   - Caso use artefato puro, suba com `./run.sh +exec server.cfg` (Linux) ou `FXServer.exe +exec server.cfg` (Windows).

## Próximos passos sugeridos

- Criar módulos específicos (`[jobs]`, `[illegal]`, `[housing]`, `[phone]`).
- Integrar inventário (ex.: `ox_inventory`) e sistema de itens.
- Conectar com um framework completo (QBCore, ESX, NoPixel inspired) caso deseje funcionalidades prontas.
- Adicionar interface (NUI) personalizada para menus, tablets e aplicativos.

Sinta-se à vontade para adaptar a estrutura: este repositório é apenas a fundação para acelerar a criação da sua city.
