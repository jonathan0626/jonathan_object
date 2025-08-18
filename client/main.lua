local DisplayedProps = {}     -- 已生成的物件
local DisplayedPeds = {}      -- 已生成的 Ped
local forceHidden = {}        -- 用來記錄每個 Config 物件/ Ped 是否被 "按 X" 強制隱藏
local currentShowingIndex = nil -- 當前正在顯示 UI 的 Config 索引 (i)

-- 是否有任何 UI 正在顯示 (只做簡單判斷，真正判斷哪個 i 正在顯示用上面那個變數)
local DisplayedText = false

-- 顯示 NUI UI
function ShowPropText(title, description, size, showCloseHint)
    SendNUIMessage({
        action = 'showText',
        title = title or '',
        description = description or '',
        size = size or 14,
        showCloseHint = showCloseHint
    })
    DisplayedText = true
end

-- 隱藏 NUI UI
function HidePropText()
    SendNUIMessage({ action = 'hideText' })
    DisplayedText = false
    currentShowingIndex = nil
end

Citizen.CreateThread(function()
    -- 初始化 forceHidden
    for i=1, #Config.Props do
        forceHidden[i] = false
    end

    -- Thread B: 專門檢查按鍵 (按 X = 73)
    Citizen.CreateThread(function()
        while true do
            Citizen.Wait(0)
            if DisplayedText and currentShowingIndex then
                if IsControlJustPressed(0, 73) then
                    -- 將當前正在顯示的那一個項目強制隱藏
                    forceHidden[currentShowingIndex] = true
                    HidePropText()
                end
            end
        end
    end)

    -- Thread A: 每 500ms 掃描一次
    while true do
        Citizen.Wait(500)
        
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)

        -- 尋找「最想顯示」的物件/ Ped
        local bestIndex = nil
        local bestDist = 999999.0

        for i, entityData in ipairs(Config.Props) do
            local dist = #(playerCoords - vector3(entityData.coords.x, entityData.coords.y, entityData.coords.z))

            -----------------------------------------------------------
            -- 1. 先生成物件 (model) 或 Ped (ped)
            -----------------------------------------------------------
            -- 物件
            if entityData.model and dist < Config.propdistance then
                if entityData.radius and entityData.maxprop then
                    if not DisplayedProps[i] then
                        DisplayedProps[i] = {}
                    end

                    local currentCount = #DisplayedProps[i]
                    local minDistance = entityData.mindistance or 2.0  -- 物件間的最小距離
                    local maxAttempts = 30                             -- 最多嘗試次數，避免卡死

                    while currentCount < entityData.maxprop do
                        local foundPosition = false
                        local attempt = 0

                        while attempt < maxAttempts do
                            attempt = attempt + 1
                            local randomX = entityData.coords.x + math.random(-entityData.radius, entityData.radius)
                            local randomY = entityData.coords.y + math.random(-entityData.radius, entityData.radius)
                            local groundZ = entityData.coords.z

                            local _, z = GetGroundZFor_3dCoord(randomX, randomY, groundZ + 100.0, true)
                            if z then groundZ = z end

                            -- 檢查是否和已存在的物件距離足夠
                            local canSpawn = true
                            for _, existingObj in ipairs(DisplayedProps[i]) do
                                local existingPos = GetEntityCoords(existingObj)
                                if #(vector3(randomX, randomY, groundZ) - existingPos) < minDistance then
                                    canSpawn = false
                                    break
                                end
                            end

                            if canSpawn then
                                -- 可以生成
                                ESX.Game.SpawnLocalObject(entityData.model, vector3(randomX, randomY, groundZ), function(obj)
                                    SetEntityHeading(obj, math.random(0, 360))
                                    PlaceObjectOnGroundProperly(obj)
                                    FreezeEntityPosition(obj, true)
                                    table.insert(DisplayedProps[i], obj)
                                end)

                                currentCount = currentCount + 1
                                foundPosition = true
                                break
                            end
                        end

                        -- 若多次嘗試都失敗，就跳出避免浪費效能
                        if not foundPosition then
                            break
                        end
                    end
                else
                    -- 單一物件 (沒有 radius、maxprop 的情況)
                    if not DisplayedProps[i] then
                        ESX.Game.SpawnLocalObject(entityData.model, entityData.coords, function(obj)
                            SetEntityHeading(obj, entityData.coords.w)
                            PlaceObjectOnGroundProperly(obj)
                            FreezeEntityPosition(obj, true)
                            DisplayedProps[i] = obj
                        end)
                    end
                end
            end

            -- Ped
            if entityData.ped and dist < Config.propdistance then
                if not DisplayedPeds[i] then
                    local pedModel = GetHashKey(entityData.ped)
                    RequestModel(pedModel)
                    while not HasModelLoaded(pedModel) do
                        Citizen.Wait(10)
                    end
                    local pedEntity = CreatePed(4, pedModel, entityData.coords.x, entityData.coords.y, entityData.coords.z, entityData.coords.w, false, true)
                    
                    SetEntityInvincible(pedEntity, true)
                    SetBlockingOfNonTemporaryEvents(pedEntity, true)
                    FreezeEntityPosition(pedEntity, true)
                    SetEntityCollision(pedEntity, false, false)
                    PlaceObjectOnGroundProperly(pedEntity)

                    if entityData.anim and entityData.anim.dict and entityData.anim.name then
                        RequestAnimDict(entityData.anim.dict)
                        while not HasAnimDictLoaded(entityData.anim.dict) do
                            Citizen.Wait(10)
                        end
                        TaskPlayAnim(pedEntity, entityData.anim.dict, entityData.anim.name, 8.0, -8.0, -1, 1, 0, false, false, false)
                    end
                    
                    DisplayedPeds[i] = pedEntity
                end
            end

            -----------------------------------------------------------
            -- 2. 判斷是否在可顯示文字範圍內 & 沒有被強制隱藏
            -----------------------------------------------------------
            if dist < Config.textdistance then
                if (entityData.title or entityData.description) and (not forceHidden[i]) then
                    -- 跟玩家距離更近的優先顯示
                    if dist < bestDist then
                        bestDist = dist
                        bestIndex = i
                    end
                end
            else
                -- 如果玩家已經離開該物件/ Ped 的文字範圍，則把 forceHidden[i] 重置為 false
                if forceHidden[i] then
                    forceHidden[i] = false
                end
            end
        end

        -- 顯示或隱藏 UI
        if bestIndex then
            -- 如果「原本沒在顯示」或「正在顯示的不是同一個 index」，才重新 Show
            if (not DisplayedText) or (currentShowingIndex ~= bestIndex) then
                currentShowingIndex = bestIndex
                ShowPropText(
                    Config.Props[bestIndex].title,
                    Config.Props[bestIndex].description,
                    Config.Props[bestIndex].textsize or 14,
                    true -- 顯示提示「按 X 關閉」
                )
            end
        else
            -- 如果沒有任何可以顯示的項目，則隱藏
            if DisplayedText then
                HidePropText()
            end
        end
    end
end)

-- 清理非白名單物件
RegisterNetEvent('myplugin:clearprops')
AddEventHandler('myplugin:clearprops', function()
    local playerPed = PlayerPedId()
    local playerPos = GetEntityCoords(playerPed)
    local handle, object = FindFirstObject()
    local success

    repeat
        local pos = GetEntityCoords(object)
        local model = GetEntityModel(object)

        if #(playerPos - pos) < Config.clearprop_radius then
            local found = false
            for _, prop in pairs(Config.Props) do
                -- 要比對 model 要用 GetHashKey(prop.model) == model，否則要存比較多判斷
                if prop.model and GetHashKey(prop.model) == model then
                    found = true
                    break
                end
            end

            if not found then
                DeleteEntity(object)
            end
        end

        success, object = FindNextObject(handle)
    until not success

    EndFindObject(handle)
end)

-- (以下若跟上面事件重複，可視需求自行刪除或合併)
RegisterNetEvent('myplugin:clearprops')
AddEventHandler('myplugin:clearprops', function()
    local playerPed = PlayerPedId()
    local playerPos = GetEntityCoords(playerPed)
    local handle, object = FindFirstObject()
    local success

    repeat
        local pos = GetEntityCoords(object)
        local model = GetEntityModel(object)

        if #(playerPos - pos) < Config.clearprop_radius then
            local found = false
            for _, prop in pairs(Config.Props) do
                if prop.model == model then
                    found = true
                    break
                end
            end

            if not found then
                DeleteEntity(object)
            end
        end

        success, object = FindNextObject(handle)
    until not success

    EndFindObject(handle)
end)
