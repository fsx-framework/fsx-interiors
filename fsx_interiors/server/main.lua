-- SPDX-License-Identifier: Apache-2.0
-- Changes a place for every player, also for those who join later, or for one.
local BAG = 'fsx_interiors'
local everyone = {} -- id -> choice
local single = {}   -- player -> id -> choice. Kept here, because a game can write into its own state

GlobalState[BAG] = everyone
for _, player in ipairs(GetPlayers()) do Player(player).state:set(BAG, nil, true) end

--- Puts `value` for a place into a list and sends the list out.
local function set(list, state, id, value)
    if not Places[id] then return false, 'NOT_FOUND' end
    local choice, code
    if value ~= nil then
        choice, code = Plan.choice(id, value)
        if choice == nil then return false, code end
    end
    list[id] = choice
    state:set(BAG, list, true)
    return true
end

AddEventHandler('playerDropped', function() single[tonumber(source)] = nil end)

--- true, false, a look, or
--- { look = name, options = { name = value }, extras = { name, ... }, color = number }.
--- nil goes back to config.lua.
exports('setPlace', function(id, value)
    return set(everyone, GlobalState, id, value)
end)

--- The same for one player. nil goes back to what everyone sees.
exports('setPlaceFor', function(player, id, value)
    player = tonumber(player)
    if not player or not GetPlayerName(player) then return false, 'PLAYER_NOT_FOUND' end
    single[player] = single[player] or {}
    return set(single[player], Player(player).state, id, value)
end)

--- What everyone sees, or what one player sees.
exports('getPlace', function(id, player)
    if not Places[id] then return nil end
    local choice = (single[tonumber(player)] or {})[id]
    if choice == nil then choice = everyone[id] end
    if choice == nil then choice = Plan.configured(id) end
    return choice or false
end)

exports('getPlaces', function() return Places end)

local WORDS = {
    BAD_LOOK = 'has no such look', BAD_OPTION = 'has no such option', BAD_EXTRA = 'has no such extra',
    BAD_COLOR = 'has no such color', GAME_BUILD = 'needs a newer game build',
    INVALID_ARGUMENT = 'must be true, false, a look or a table',
}
for id in pairs(Config.places or {}) do
    local code, _
    if Places[id] then _, code = Plan.configured(id) end
    local problem = not Places[id] and 'is not a place' or WORDS[code]
    if problem then print(('[fsx_interiors] config.lua: %s %s. See docs/places.md'):format(tostring(id), problem)) end
end
