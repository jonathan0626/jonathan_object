




fx_version 'cerulean'
game 'gta5'

author 'jonathan'

shared_scripts {'@es_extended/locale.lua','@es_extended/imports.lua','locales/*.lua','config.lua'}
server_script {
    'server/main.lua'

}
client_script 'client/main.lua'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}

ui_page 'html/index.html'
