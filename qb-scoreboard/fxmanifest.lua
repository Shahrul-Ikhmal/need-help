fx_version 'cerulean'
game 'gta5'

author 'Junnn K'
description 'Advanced Overhauled Scoreboard for QB-Core'
version '2.0.0'

shared_script '@qb-core/shared/locale.lua'

ui_page 'html/index.html'

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

files {
    'html/index.html',
    'html/style.css',
    'html/app.js',
    'html/font-awesome.css'
}
