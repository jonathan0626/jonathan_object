-- A slot owns a single static asset or a group of scattered props. Each visit
-- gets a fresh state so a delayed load cannot create anything after departure.
PropStream = {}

local active, queue, inUse = {}, {}, {}
local workers, maxWorkers = 0, 4
local loadTimeout, retryDelay = 5000, 15000
local spawn2 = Config.propdistance ^ 2
local release2 = (Config.propdistance + math.max(0, Config.despawn_buffer or 20)) ^ 2

local function elapsed(start)
    return (GetGameTimer() - start) & 0xffffffff
end

function PropStream.distance2(a, b)
    local dx, dy, dz = a.x - b.x, a.y - b.y, a.z - b.z
    return dx * dx + dy * dy + dz * dz
end

local function exists(handle, slot)
    return DoesEntityExist(handle) and (GetEntityModel(handle) & 0xffffffff) == slot.hash
end

-- Both the model and animation dictionary can be shared by multiple workers.
local function request(key)
    if not inUse[key] then
        if type(key) == 'string' then RequestAnimDict(key) else RequestModel(key) end
    end
    inUse[key] = (inUse[key] or 0) + 1
end

local function release(key)
    if not key or not inUse[key] then return end
    if inUse[key] > 1 then
        inUse[key] = inUse[key] - 1
        return
    end
    inUse[key] = nil
    if type(key) == 'string' then RemoveAnimDict(key) else SetModelAsNoLongerNeeded(key) end
end

local function awaitAsset(state, key, loaded)
    local start = GetGameTimer()
    request(key)
    while active[state.slot] == state do
        if loaded(key) then return true end
        if elapsed(start) >= loadTimeout then break end
        Wait(40)
    end
    return false
end

-- sqrt gives a uniform distribution over the disc, including decimal radii.
-- Check spacing in the plane before issuing a ground probe.
local function scatter(slot, handles)
    local entry, anchor = slot.entry, slot.entry.coords
    local spacing2 = (entry.mindistance or 2.0) ^ 2
    local positions = {}
    for i, handle in ipairs(handles) do positions[i] = GetEntityCoords(handle) end

    for _ = 1, 30 do
        local r, angle = entry.radius * math.sqrt(math.random()), 2 * math.pi * math.random()
        local x, y = anchor.x + r * math.cos(angle), anchor.y + r * math.sin(angle)
        local available = true
        for _, pos in ipairs(positions) do
            if (x - pos.x) ^ 2 + (y - pos.y) ^ 2 < spacing2 then
                available = false
                break
            end
        end
        if available then
            local found, z = GetGroundZFor_3dCoord(x, y, anchor.z + 100.0, true)
            return x, y, found and z or anchor.z, math.random() * 360.0
        end
    end
end

local function create(state, animate)
    local slot, handles = state.slot, state.handles
    local pos = slot.entry.coords
    local x, y, z, heading = pos.x, pos.y, pos.z, pos.w or 0.0
    if slot.scatter then
        x, y, z, heading = scatter(slot, handles)
        if not x then return false end
    end

    local handle
    if slot.ped then
        handle = CreatePed(4, slot.hash, x, y, z, heading, false, true)
    else
        handle = CreateObject(slot.hash, x, y, z, false, false, false)
    end
    if handle == 0 or not DoesEntityExist(handle) then return false end

    handles[#handles + 1] = handle
    SetEntityAsMissionEntity(handle, true, false)
    if slot.ped then
        SetEntityInvincible(handle, true)
        SetBlockingOfNonTemporaryEvents(handle, true)
        SetEntityCollision(handle, false, false)
        if animate then
            local anim = slot.entry.anim
            TaskPlayAnim(handle, anim.dict, anim.name, 8.0, -8.0, -1, 1, 0, false, false, false)
        end
    else
        SetEntityHeading(handle, heading)
        PlaceObjectOnGroundProperly(handle)
    end
    FreezeEntityPosition(handle, true)
    return true
end

local function populate(state)
    local slot = state.slot
    local hash = slot.hash
    if not IsModelInCdimage(hash) or not IsModelValid(hash) or IsModelAPed(hash) ~= slot.ped
        or IsModelAVehicle(hash) then
        return 'unavailable or incompatible model'
    end
    state.model = hash
    if not awaitAsset(state, hash, HasModelLoaded) then return 'model timeout' end

    local anim = slot.ped and slot.entry.anim
    local animate = false
    if anim and anim.dict and anim.name and DoesAnimDictExist(anim.dict) then
        state.dict = anim.dict
        animate = awaitAsset(state, anim.dict, HasAnimDictLoaded)
    end

    while active[slot] == state and #state.handles < slot.count do
        -- The player can move or teleport while the streaming API yields.
        local player = GetEntityCoords(PlayerPedId())
        if PropStream.distance2(player, slot.entry.coords) >= spawn2 then return end
        if not create(state, animate) then return 'placement failed' end
        if #state.handles < slot.count then Wait(0) end
    end
end

local function worker()
    while #queue > 0 do
        local state = table.remove(queue)
        local slot = state.slot
        if active[slot] == state then
            local ok, reason = pcall(populate, state)
            release(state.model)
            release(state.dict)
            state.busy, state.model, state.dict = false, nil, nil
            if active[slot] == state and (not ok or reason) then
                if not state.failed then
                    print(('[jonathan_object] %s: %s'):format(slot.name, tostring(reason)))
                end
                state.failed = GetGameTimer()
            else
                state.failed = nil
            end
        end
        Wait(0)
    end
    workers = workers - 1
end

function PropStream.ensure(slot)
    local state = active[slot]
    if not state then
        state = { slot = slot, handles = {} }
        active[slot] = state
    end
    if state.busy or (state.failed and elapsed(state.failed) < retryDelay) then return end

    local handles = state.handles
    for i = #handles, 1, -1 do
        if not exists(handles[i], slot) then table.remove(handles, i) end
    end
    if #handles >= slot.count then return end

    state.busy = true
    queue[#queue + 1] = state
    if workers < maxWorkers then
        workers = workers + 1
        CreateThread(worker)
    end
end

function PropStream.prune(player)
    for slot, state in pairs(active) do
        if not player or PropStream.distance2(player, slot.entry.coords) >= release2 then
            active[slot] = nil
            for _, handle in ipairs(state.handles) do
                if exists(handle, slot) and not NetworkGetEntityIsNetworked(handle) then
                    DeleteEntity(handle)
                end
            end
        end
    end
end

function PropStream.stop()
    PropStream.prune(nil)
    queue = {}
    for key in pairs(inUse) do
        inUse[key] = 1
        release(key)
    end
end
