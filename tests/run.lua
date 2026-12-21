-- Run with Lua 5.4 from the resource root. Only the natives are simulated.
local function position(x, y, z, w) return { x = x, y = y or 0, z = z or 0, w = w or 0 } end
local function noop() end
local function yes() return true end
local function playerId() return 1 end
local function count(t)
    local n = 0
    for _ in pairs(t) do n = n + 1 end
    return n
end

local checks = 0
local function check(name, fn)
    fn()
    checks = checks + 1
    print('ok', name)
end

local function client(points)
    local hooks, threads, nextId, now = {}, {}, 10, 0
    local sim = {
        player = position(0), events = hooks, entities = {}, messages = {},
        requests = {}, releases = {}, created = 0, key = false, warnings = {},
        animRequests = 0, animReleases = 0, slow = { [9] = true }
    }
    local function newEntity(hash, x, y, z, net)
        assert(net == false)
        nextId = nextId + 1
        sim.created = sim.created + 1
        sim.entities[nextId] = { hash = hash, pos = position(x, y, z) }
        return nextId
    end
    local function register(name, handler)
        assert(not hooks[name], 'duplicate handler for ' .. name)
        hooks[name] = handler
    end
    local env = setmetatable({
        Config = { Props = points, propdistance = 10, textdistance = 3, clearprop_radius = 10, despawn_buffer = 2 },
        CreateThread = function(f) threads[#threads + 1] = { co = coroutine.create(f), due = now } end,
        Wait = coroutine.yield, GetGameTimer = function() return now end,
        PlayerPedId = playerId,
        GetEntityCoords = function(id) return id == 1 and sim.player or sim.entities[id].pos end,
        GetHashKey = function(name) return ({table = -5, prop = 8, actor = 3, invalid = 0, delayed = 9})[name] end,
        IsModelValid = yes, IsModelInCdimage = function(hash) return hash ~= 0 end,
        IsModelAPed = function(hash) return hash == 3 end,
        IsModelAVehicle = function() return false end,
        RequestModel = function(hash) sim.requests[hash] = (sim.requests[hash] or 0) + 1 end,
        HasModelLoaded = function(hash) return not sim.slow[hash] or sim.ready end,
        SetModelAsNoLongerNeeded = function(hash) sim.releases[hash] = (sim.releases[hash] or 0) + 1 end,
        CreateObject = newEntity,
        CreatePed = function(_, hash, x, y, z, _, net) return newEntity(hash, x, y, z, net) end,
        SetEntityAsMissionEntity = function(id) sim.entities[id].mission = true end,
        SetEntityHeading = function(id, heading) sim.entities[id].heading = heading end,
        FreezeEntityPosition = noop, PlaceObjectOnGroundProperly = noop,
        GetGroundZFor_3dCoord = function() return false, 0 end,
        SetEntityInvincible = noop, SetBlockingOfNonTemporaryEvents = noop, SetEntityCollision = noop,
        RequestAnimDict = function() sim.animRequests = sim.animRequests + 1 end,
        DoesAnimDictExist = yes, HasAnimDictLoaded = function() return not sim.delayAnim end,
        RemoveAnimDict = function() sim.animReleases = sim.animReleases + 1 end,
        TaskPlayAnim = function(id, _, clip) sim.entities[id].clip = clip end,
        DoesEntityExist = function(id) return sim.entities[id] ~= nil end,
        GetEntityModel = function(id) return sim.entities[id].hash end,
        DeleteEntity = function(id) sim.entities[id] = nil end,
        GetGamePool = function() return sim.pool end,
        NetworkGetEntityIsNetworked = function(id) return sim.entities[id].networked end,
        IsEntityAMissionEntity = function(id) return sim.entities[id].mission end,
        IsEntityAttached = function(id) return sim.entities[id].attached end,
        SendNUIMessage = function(msg) sim.messages[#sim.messages + 1] = msg end,
        IsControlJustPressed = function(_, key)
            assert(key == 73)
            local wasPressed = sim.key
            sim.key = false
            return wasPressed
        end,
        GetCurrentResourceName = function() return 'jonathan_object' end,
        AddEventHandler = register, RegisterNetEvent = register, RegisterNUICallback = register,
        print = function(warning) sim.warnings[#sim.warnings + 1] = warning end
    }, {__index = _G})

    function sim.advance(ms)
        local deadline = now + ms
        while now <= deadline do
            for n = #threads, 1, -1 do
                local t = threads[n]
                if t.due <= now then
                    local ok, wait = coroutine.resume(t.co)
                    assert(ok, wait)
                    if coroutine.status(t.co) == 'dead' then table.remove(threads, n)
                    else t.due = now + math.max(wait, 10) end
                end
            end
            now = now + 10
        end
    end
    function sim.clear(source)
        env.source = source
        hooks['myplugin:clearprops']()
    end
    function sim.threads() return #threads end

    assert(loadfile('client/stream.lua', 't', env))()
    assert(loadfile('client/main.lua', 't', env))()
    return sim
end

check('shipped placements parse and contain no exact duplicates', function()
    local env = {vector4 = position}
    assert(loadfile('config.lua', 't', env))()
    local seen = {}
    for i, entry in ipairs(env.Config.Props) do
        local c = entry.coords
        local key = table.concat({entry.model or entry.ped, c.x, c.y, c.z, c.w}, ',')
        assert(not seen[key], 'duplicate placement ' .. i)
        seen[key] = true
    end
    assert(next(seen))
end)

check('nearest label, stable tie, per-label dismissal and teleport reset', function()
    local s = client({
        {coords = position(1), title = 'first'},
        {coords = position(-1), title = 'second'}
    })
    s.advance(600)
    assert(#s.messages == 1 and s.messages[1].title == 'first')
    s.key = true
    s.advance(500)
    assert(s.messages[2].action == 'hideText' and s.messages[3].title == 'second')
    s.player = position(2000)
    s.advance(500)
    assert(s.messages[4].action == 'hideText' and s.threads() == 1)
    s.player = position(0)
    s.advance(500)
    assert(s.messages[5].title == 'first')
end)

check('late NUI startup replays only a visible prompt', function()
    local s = client({{coords = position(0), title = 'late'}})
    local reply = function(data) assert(data.ok) end
    s.events.ready({}, reply)
    assert(#s.messages == 0)
    s.advance(50)
    s.events.ready({}, reply)
    assert(#s.messages == 2 and s.messages[2].title == 'late')
    s.key = true
    s.advance(50)
    s.events.ready({}, reply)
    assert(#s.messages == 3 and s.messages[3].action == 'hideText')
end)

check('spawn once, repair a missing handle, retain edge buffer and unload on exit', function()
    local s = client({{coords = position(-1, 0, 1, 59), model = 'table'}})
    s.advance(1200)
    assert(s.created == 1 and s.entities[11].heading == 59)
    s.entities[11] = nil
    s.advance(500)
    assert(s.created == 2)
    s.player = position(10)
    s.advance(500)
    assert(count(s.entities) == 1)
    s.player = position(13)
    s.advance(500)
    assert(count(s.entities) == 0 and s.threads() == 1 and #s.warnings == 0)
end)

check('bad or slow models cannot block a neighboring prop, ped or label', function()
    local s = client({
        {coords = position(0), model = 'invalid'}, {coords = position(0), model = 'delayed'},
        {coords = position(0), model = 'prop', ped = 'actor', title = 'load', anim = {dict = 'd', name = 'idle'}}
    })
    s.advance(6000)
    assert(s.created == 2 and s.messages[1].title == 'load')
    assert(s.animReleases == 1 and (s.entities[11].clip or s.entities[12].clip) == 'idle')
    assert(s.requests[9] == 1 and s.releases[9] == 1 and #s.warnings == 2)
    s.ready = true
    s.advance(15500)
    assert(s.created == 3 and s.releases[9] == 2)
end)

check('one repeated slow model leaves workers free for unrelated placements', function()
    local points = {{coords = position(0), model = 'prop', ped = 'actor'}}
    for i = 1, 9 do points[#points + 1] = {coords = position(i), model = 'delayed'} end
    local s = client(points)
    s.advance(200)
    assert(s.created == 2, ('expected two ready neighbors by 200 ms, got %d'):format(s.created))
    assert(s.requests[9] == 1 and not s.releases[9])
    s.ready = true
    s.advance(500)
    assert(s.created == 11 and s.threads() == 1)
    assert(s.requests[9] == 1 and s.releases[9] == 1)
end)

check('a shared model times out once and retries together after the cooldown', function()
    local points = {}
    for i = 1, 9 do points[i] = {coords = position(i), model = 'delayed'} end
    local s = client(points)
    s.advance(5300)
    assert(s.created == 0 and s.threads() == 1)
    assert(s.requests[9] == 1 and s.releases[9] == 1)
    s.ready = true
    s.advance(14000)
    assert(s.created == 0 and s.requests[9] == 1)
    s.advance(1500)
    assert(s.created == 9 and s.requests[9] == 2 and s.releases[9] == 2)
end)

check('a later arrival can keep a request alive after its first placement leaves', function()
    local s = client({{coords = position(0), model = 'delayed'}, {coords = position(15), model = 'delayed'}})
    s.advance(100)
    s.player = position(7)
    s.advance(500)
    s.player = position(15)
    s.advance(500)
    s.ready = true
    s.advance(100)
    assert(s.created == 1 and s.entities[11].pos.x == 15)
    assert(s.requests[9] == 1 and s.releases[9] == 1)
end)

check('distinct slow requests still respect the four-worker cap and cancel cleanly', function()
    local points = {}
    for i = 1, 8 do points[i] = {coords = position(i), model = i + 10} end
    local s = client(points)
    for _, point in ipairs(points) do s.slow[point.model] = true end
    s.advance(100)
    assert(count(s.requests) == 4 and s.threads() == 5)
    s.player = position(100)
    s.advance(650)
    assert(count(s.requests) == 4 and count(s.releases) == 4)
    assert(s.threads() == 1 and s.created == 0)
end)

check('peds share a delayed dictionary and keep their model until the last placement', function()
    local points = {{coords = position(0), model = 'prop', ped = 'actor'}}
    for i = 1, 7 do
        points[#points + 1] = {coords = position(i), ped = 'actor', anim = {dict = 'd', name = 'idle'}}
    end
    local s = client(points)
    s.delayAnim = true
    s.advance(200)
    assert(s.created == 2 and s.requests[3] == 1 and not s.releases[3])
    assert(s.animRequests == 1 and s.animReleases == 0)
    s.delayAnim = false
    s.advance(300)
    local animated = 0
    for _, entity in pairs(s.entities) do
        if entity.clip == 'idle' then animated = animated + 1 end
    end
    assert(s.created == 9 and animated == 7 and s.releases[3] == 1)
    assert(s.animReleases == 1 and s.threads() == 1)
end)

check('leaving during a shared animation releases all model references', function()
    local s = client({
        {coords = position(1), ped = 'actor', anim = {dict = 'd', name = 'idle'}},
        {coords = position(2), ped = 'actor', anim = {dict = 'd', name = 'idle'}}
    })
    s.delayAnim = true
    s.advance(100)
    s.player = position(100)
    s.advance(600)
    assert(s.created == 0 and s.releases[3] == 1 and s.animReleases == 1 and s.threads() == 1)
end)

check('timed-out animation still leaves a usable ped', function()
    local s = client({{coords = position(0), ped = 'actor', anim = {dict = 'd', name = 'idle'}}})
    s.delayAnim = true
    s.advance(6000)
    assert(s.created == 1 and not s.entities[11].clip and s.animReleases == 1)
    assert(s.releases[3] == 1 and #s.warnings == 0)
end)

check('departure cancels pending shared loads without stale spawns', function()
    local s = client({{coords = position(0), model = 'delayed'}, {coords = position(1), model = 'delayed'}})
    s.advance(100)
    assert(s.requests[9] == 1)
    s.player = position(100)
    s.ready = true
    s.advance(800)
    assert(s.created == 0 and s.releases[9] == 1 and s.threads() == 1)
end)

check('disc placement respects count, spacing and failed ground probe fallback', function()
    math.randomseed(10)
    local s = client({{coords = position(0, 0, 4), model = 'prop', radius = 8.5, maxprop = 5, mindistance = 2}})
    s.advance(1100)
    assert(count(s.entities) == 5 and s.created == 5)
    for id, object in pairs(s.entities) do
        local p = object.pos
        assert(p.z == 4 and p.x * p.x + p.y * p.y <= 8.5 ^ 2)
        for other, obj in pairs(s.entities) do
            if id ~= other then assert((p.x - obj.pos.x)^2 + (p.y - obj.pos.y)^2 >= 4) end
        end
    end
end)

check('impossible spacing is bounded and backed off', function()
    local s = client({{coords = position(0), model = 'prop', radius = 1, maxprop = 5, mindistance = 10}})
    s.advance(2200)
    assert(s.created == 1 and s.requests[8] == 1 and #s.warnings == 1 and s.threads() == 1)
end)

check('resource stop deletes owned entities and releases pending requests', function()
    local s = client({{coords = position(0), model = 'delayed'}, {coords = position(0), model = 'prop', title = 'x'}})
    s.advance(100)
    s.events.onResourceStop('other')
    assert(count(s.entities) == 1)
    s.events.onResourceStop('jonathan_object')
    assert(count(s.entities) == 0 and s.releases[9] == 1 and s.messages[2].action == 'hideText')
end)

check('cleanup skips configured, attached, mission, networked and distant objects', function()
    local s = client({{coords = position(100), model = 'table'}})
    s.pool = {2, 3, 4, 5, 6, 7}
    for _, id in ipairs(s.pool) do s.entities[id] = {pos = position(1), hash = 4} end
    s.entities[2].hash = -5
    s.entities[3].attached = true
    s.entities[4].networked = true
    s.entities[5].mission = true
    s.entities[6].pos = position(15)
    s.clear(0)
    assert(count(s.entities) == 6)
    s.clear(65535)
    assert(count(s.entities) == 5 and not s.entities[7])
end)

check('only an online ESX admin can trigger client cleanup', function()
    local cmd, sent
    local env = setmetatable({
        RegisterCommand = function(name, fn) assert(name == 'clearprops') cmd = fn end,
        ESX = {GetPlayerFromId = function(id)
            if id == 2 then return nil end
            return {getGroup = function() return id == 3 and 'admin' or 'user' end}
        end},
        TriggerClientEvent = function(event, target) sent = {event, target} end,
        print = noop
    }, {__index = _G})
    assert(loadfile('server/main.lua', 't', env))()
    cmd(0)
    cmd(2)
    assert(sent == nil)
    cmd(1)
    assert(sent[1] == 'esx:showNotification' and sent[2] == 1)
    cmd(3)
    assert(sent[1] == 'myplugin:clearprops' and sent[2] == 3)
end)

print(('%d checks passed'):format(checks))
