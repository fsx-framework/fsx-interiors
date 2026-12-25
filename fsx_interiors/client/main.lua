-- SPDX-License-Identifier: Apache-2.0
-- Loads the places when the player joins and changes them for scripts.
local BAG = 'fsx_interiors'
local ROOM_TIMEOUT = 15000
local now = {}      -- id -> the choice that is shown. nil: left alone
local own = {}      -- id -> what a script in this game chose
local mine = {}     -- id -> what a server script chose for this player
local everyone = {} -- id -> what a server script chose for everyone
local waiting = {}  -- id -> furniture for rooms that the game still loads
local working = false

local function furnish(room, sets, tints)
    local changed = false
    for name, on in pairs(sets) do
        local is = IsInteriorEntitySetActive(room, name)
        is = is == true or is == 1
        if is ~= on then
            if on then ActivateInteriorEntitySet(room, name) else DeactivateInteriorEntitySet(room, name) end
            changed = true
        end
    end
    for name, color in pairs(tints) do
        SetInteriorEntitySetColor(room, name, color)
        changed = true
    end
    if changed then RefreshInterior(room) end
end

--- Furnishes the rooms of one place that are there. True when none is left.
local function step(id, job)
    for i = #job.rooms, 1, -1 do
        local p = job.rooms[i]
        local room = GetInteriorAtCoords(p[1] + 0.0, p[2] + 0.0, p[3] + 0.0)
        if room ~= 0 then
            furnish(room, job.sets, job.tints)
            table.remove(job.rooms, i)
        elseif GetGameTimer() > job.stop then
            print(('[fsx_interiors] %s: no room at %.1f, %.1f, %.1f'):format(id, p[1], p[2], p[3]))
            table.remove(job.rooms, i)
        end
    end
    return #job.rooms == 0
end

-- One thread for all places, and only while there is something to do.
local function work()
    if working then return end
    working = true
    CreateThread(function()
        while next(waiting) do
            for id, job in pairs(waiting) do
                if step(id, job) then waiting[id] = nil end
            end
            if next(waiting) then Wait(250) end
        end
        working = false
    end)
end

local function show(id, choice)
    local place, parts, sets, tints = Places[id], Plan.of(id, choice)
    now[id] = choice
    -- what goes first, so that two looks are never there together
    for name, on in pairs(parts) do
        if not on and IsIplActive(name) then RemoveIpl(name) end
    end
    for name, on in pairs(parts) do
        if on and not IsIplActive(name) then RequestIpl(name) end
    end
    waiting[id] = nil
    if choice and next(sets) then
        waiting[id] = {
            rooms = { table.unpack(place.rooms or { { place.x, place.y, place.z } }) },
            sets = sets, tints = tints, stop = GetGameTimer() + ROOM_TIMEOUT,
        }
        work()
    end
    TriggerEvent('fsx_interiors:changed', id, choice)
end

--- What a place should be: the first of these that says something.
local function wanted(id)
    for _, list in ipairs({ own, mine, everyone }) do
        if list[id] ~= nil then return list[id] end
    end
    return (Plan.configured(id))
end

local function update(id)
    local choice = wanted(id)
    if choice == nil and now[id] ~= nil then choice = false end
    if choice ~= nil and not Plan.same(now[id], choice) then show(id, choice) end
end

local function updateAll()
    for id in pairs(Places) do update(id) end
end

local function known(value)
    return type(value) == 'table' and value or {}
end

CreateThread(function()
    everyone = known(GlobalState[BAG])
    updateAll()
    -- the player has no id of their own before this
    while not NetworkIsPlayerActive(PlayerId()) do Wait(250) end
    mine = known(LocalPlayer.state[BAG])
    updateAll()
end)

AddStateBagChangeHandler(BAG, '', function(bag, _, all)
    if bag == 'global' then
        everyone = known(all)
    elseif bag == ('player:%d'):format(GetPlayerServerId(PlayerId())) then
        mine = known(all)
    else
        return
    end
    updateAll()
end)

--- Change a place in this game: true, false, a look, or
--- { look = name, options = { name = value }, extras = { name, ... }, color = number }.
--- nil goes back to what the server says.
exports('setPlace', function(id, value)
    if not Places[id] then return false, 'NOT_FOUND' end
    local choice, code
    if value ~= nil then
        choice, code = Plan.choice(id, value)
        if choice == nil then return false, code end
    end
    own[id] = choice
    update(id)
    return true
end)

exports('getPlace', function(id)
    if not Places[id] then return nil end
    return now[id] or false
end)

exports('getPlaces', function() return Places end)
