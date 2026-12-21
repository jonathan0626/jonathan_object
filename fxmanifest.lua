fx_version 'cerulean'
game 'gta5'

author 'jonathan'
description 'Local prop and ped streaming with proximity labels'

dependency 'es_extended'

client_scripts {
    'config.lua',
    'client/stream.lua',
    'client/main.lua'
}

server_scripts {
    '@es_extended/imports.lua',
    'server/main.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}
