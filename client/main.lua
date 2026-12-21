local grid, protected, dismissed = {}, {}, {}
local spawn2 = Config.propdistance ^ 2
local text2 = Config.textdistance ^ 2
local cellSize = math.max(1, Config.propdistance, Config.textdistance)
local visible, checkingInput, clearing

-- Hashes are normalized once so numeric hashes and model names share a key.
local function slot(entry, name, ped)
    local hash = (type(name) == 'number' and name or GetHashKey(name)) & 0xffffffff
    if not ped then protected[hash] = true end
    local scatter = not ped and entry.radius and entry.maxprop
    return {
        entry = entry, name = name, hash = hash, ped = ped, scatter = scatter,
        count = scatter and math.max(0, math.floor(entry.maxprop)) or 1
    }
end

local function cell(pos)
    return math.floor(pos.x / cellSize), math.floor(pos.y / cellSize)
end

for index, entry in ipairs(Config.Props) do
    local x, y = cell(entry.coords)
    grid[x] = grid[x] or {}
    grid[x][y] = grid[x][y] or {}
    local bucket = grid[x][y]
    bucket[#bucket + 1] = {
        index = index,
        entry = entry,
        prop = entry.model and slot(entry, entry.model, false),
        ped = entry.ped and slot(entry, entry.ped, true)
    }
end

local function hide()
    if visible then
        visible = nil
        SendNUIMessage({ action = 'hideText' })
    end
end

local function watchDismiss()
    while visible do
        if IsControlJustPressed(0, 73) then
            dismissed[visible] = true
            hide()
        end
        Wait(0)
    end
    checkingInput = false
end

local function sendLabel(entry)
    SendNUIMessage({
        action = 'showText',
        title = entry.title or '',
        description = entry.description or '',
        size = entry.textsize or 14,
        showCloseHint = true
    })
end

-- CEF may finish loading after the first proximity tick or be reloaded later.
RegisterNUICallback('ready', function(_, reply)
    if visible then sendLabel(visible.entry) end
    reply({ ok = true })
end)

local function show(point)
    if visible == point then return end
    if not point then return hide() end
    visible = point
    sendLabel(point.entry)
    if not checkingInput then
        checkingInput = true
        CreateThread(watchDismiss)
    end
end

local function update(player)
    PropStream.prune(player)
    -- Handle teleports, including jumps beyond all nine neighboring cells.
    for point in pairs(dismissed) do
        if PropStream.distance2(player, point.entry.coords) >= text2 then dismissed[point] = nil end
    end

    local cx, cy = cell(player)
    local best, best2 = nil, text2
    for x = cx - 1, cx + 1 do
        local column = grid[x]
        if column then
            for y = cy - 1, cy + 1 do
                local bucket = column[y]
                if bucket then
                    for _, point in ipairs(bucket) do
                        local entry = point.entry
                        local d2 = PropStream.distance2(player, entry.coords)
                        if d2 < spawn2 then
                            if point.prop then PropStream.ensure(point.prop) end
                            if point.ped then PropStream.ensure(point.ped) end
                        end
                        if (entry.title or entry.description) and not dismissed[point]
                            and (d2 < best2 or (d2 == best2 and best and point.index < best.index)) then
                            best, best2 = point, d2
                        end
                    end
                end
            end
        end
    end
    show(best)
end

CreateThread(function()
    while true do
        update(GetEntityCoords(PlayerPedId()))
        Wait(500)
    end
end)

-- Only process requests sent by the admin command on the server. Keep mission
-- entities, attachments, networked objects and every configured model intact.
RegisterNetEvent('myplugin:clearprops', function()
    if source ~= 65535 or clearing then return end
    clearing = true
    local center = GetEntityCoords(PlayerPedId())
    local range2 = Config.clearprop_radius ^ 2
    for i, handle in ipairs(GetGamePool('CObject')) do
        if DoesEntityExist(handle) and not protected[GetEntityModel(handle) & 0xffffffff]
            and not NetworkGetEntityIsNetworked(handle) and not IsEntityAMissionEntity(handle)
            and not IsEntityAttached(handle) and PropStream.distance2(center, GetEntityCoords(handle)) < range2 then
            SetEntityAsMissionEntity(handle, true, false)
            DeleteEntity(handle)
        end
        if i % 64 == 0 then Wait(0) end
    end
    clearing = false
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    hide()
    PropStream.stop()
end)
