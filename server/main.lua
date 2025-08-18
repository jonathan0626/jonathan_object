RegisterCommand('clearprops', function(source, args, rawCommand)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.getGroup() == 'admin' then
        TriggerClientEvent('myplugin:clearprops', source)
    else
        TriggerClientEvent('esx:showNotification', source, "你沒有權限使用此指令！","warning")
    end
end, false)
