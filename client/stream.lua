-- A slot owns a single static asset or a group of scattered props. Each visit
-- gets a fresh state so a delayed load cannot create anything after departure.
PropStream = {}

local active, queue, pending, inUse = {}, {}, {}, {}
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

-- One worker polls each distinct model or animation dictionary. A placement
-- can join an existing request even after the worker has started waiting.
local worker
local function enqueue(state, key)
    local batch = pending[key]
    if batch then
        batch[#batch + 1] = state
        return
    end
    batch = { key = key, state }
    pending[key] = batch
    queue[#queue + 1] = batch
    if workers < maxWorkers then
        workers = workers + 1
        CreateThread(worker)
    end
end

local function needed(batch)
    for _, state in ipairs(batch) do
        if active[state.slot] == state then return true end
    end
    return false
end

local function awaitAsset(batch)
    local key = batch.key
    local loaded = type(key) == 'string' and HasAnimDictLoaded or HasModelLoaded
    local start = GetGameTimer()
    if not needed(batch) then return false end
    request(key)
    batch.requested = true
    while needed(batch) do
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

local function populate(state, animate)
    local slot = state.slot
    while active[slot] == state and #state.handles < slot.count do
        -- The player can move or teleport while the streaming API yields.
        local player = GetEntityCoords(PlayerPedId())
        if PropStream.distance2(player, slot.entry.coords) >= spawn2 then return end
        if not create(state, animate) then return 'placement failed' end
        if #state.handles < slot.count then Wait(0) end
    end
end

local function finish(state, reason)
    release(state.model)
    state.busy, state.model = false, nil
    if active[state.slot] == state and reason then
        if not state.failed then
            print(('[jonathan_object] %s: %s'):format(state.slot.name, tostring(reason)))
        end
        state.failed = GetGameTimer()
    else
        state.failed = nil
    end
end

local waitingForAnimation = {}
local function place(state, key, ready)
    -- A timed-out dictionary still permits a standing ped.
    if type(key) == 'string' then return populate(state, ready) end
    if not ready then return 'model timeout' end
    local slot = state.slot
    local anim = slot.ped and slot.entry.anim
    if anim and anim.dict and anim.name and DoesAnimDictExist(anim.dict) then
        -- Hold this ped's model until its animation batch completes.
        request(key)
        state.model = key
        enqueue(state, anim.dict)
        return waitingForAnimation
    end
    return populate(state, false)
end

worker = function()
    while #queue > 0 do
        local batch = table.remove(queue)
        local ok, ready = pcall(awaitAsset, batch)
        pending[batch.key] = nil
        for i, state in ipairs(batch) do
            if active[state.slot] == state then
                if not ok then
                    finish(state, ready)
                else
                    local placed, reason = pcall(place, state, batch.key, ready)
                    if not placed or reason ~= waitingForAnimation then
                        finish(state, reason)
                        -- Spread entity creation across frames. Handing off to a
                        -- shared dictionary or processing a timeout needs no yield.
                        if not reason and i < #batch then Wait(0) end
                    end
                end
            end
        end
        if batch.requested then release(batch.key) end
        Wait(0)
    end
    workers = workers - 1
end

local function compatible(slot)
    local hash = slot.hash
    return IsModelInCdimage(hash) and IsModelValid(hash) and IsModelAPed(hash) == slot.ped
        and not IsModelAVehicle(hash)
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

    local ok, valid = pcall(compatible, slot)
    if not ok or not valid then
        return finish(state, 'unavailable or incompatible model')
    end
    state.busy = true
    enqueue(state, slot.hash)
end

function PropStream.prune(player)
    for slot, state in pairs(active) do
        if not player or PropStream.distance2(player, slot.entry.coords) >= release2 then
            active[slot] = nil
            release(state.model)
            state.model = nil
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
    queue, pending = {}, {}
    for key in pairs(inUse) do
        inUse[key] = 1
        release(key)
    end
end
