fx_version 'cerulean'
game 'gta5'

author 'pahreeyy'
description 'Billboard Motion Line Media with Radius Sound'
version '1.0.0'

-- Wajib memanggil ox_lib untuk mendeteksi jarak player (QBOX Standard)
shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}