-- Only the invoking administrator's client may clean up local scenery.
RegisterCommand('clearprops', function(source)
    if source == 0 then
        print('[jonathan_object] Run /clearprops in game, near the objects to remove.')
        return
    end

    local player = ESX.GetPlayerFromId(source)
    if not player then return end
    if player.getGroup() ~= 'admin' then
        TriggerClientEvent('esx:showNotification', source, '你沒有權限使用此指令！', 'warning')
        return
    end

    TriggerClientEvent('myplugin:clearprops', source)
end, false)
