fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'GPT-5.1 Codex'
description 'RP Core base para servidores inspirados no Cidade Alta'
version '0.1.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'shared/*.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/main.lua',
    'server/commands.lua'
}

escrow_ignore {
    'config.lua',
    'shared/*.lua'
}
