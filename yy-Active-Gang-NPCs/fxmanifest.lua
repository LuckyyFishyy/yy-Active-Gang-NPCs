
-- By using this script, you agree to the EULA provided by LuckyyFishyy

fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Fishyy/Luckyy'
description 'A script to control gang NPC behavior in FiveM'
version '1.0.0'

resource_type 'gametype' { name = 'Active-Gang-NPCs' }

shared_script {
    'config.lua',
}

client_script{
    'client/client.lua',
}

server_script{
    'server/server.lua',
}