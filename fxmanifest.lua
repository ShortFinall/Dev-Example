fx_version 'cerulean'
game 'gta5'

lua54 'yes'

-- Resource metadata
name 'custom_item_metadata'
author 'YourNameHere'
description 'Example resource using ox_inventory, ox_lib, and qbox to update item metadata via user input'
version '1.0.0'

-- Dependencies
dependency 'ox_inventory'
dependency 'ox_lib'
dependency 'qbx_core' -- alias for qbox

-- Client and Server Scripts
client_scripts {
    'client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}