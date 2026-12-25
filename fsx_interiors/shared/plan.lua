-- SPDX-License-Identifier: Apache-2.0
-- What a place needs for a choice. A choice is false (off) or
-- { look = name or nil, options = { name = value }, extras = { name = true }, color = number or nil }.
Plan = {}

for id, place in pairs(Config.own or {}) do Places[id] = place end

-- A server that does not set a build tells 0: it leaves that to the players.
local build = IsDuplicityVersion() and GetConvarInt('sv_enforceGameBuild', 0) or GetGameBuildNumber()

local function add(to, names, value)
    for _, name in ipairs(names or {}) do to[name] = value end
end

local function look(place, value)
    local name = value.look
    if name == nil then name = place.look end
    if name == nil then return nil end
    name = tostring(name)
    if not (place.looks and place.looks[name]) then return nil, 'BAD_LOOK' end
    return name
end

local function options(place, value)
    local given, known, out = value.options or {}, place.options or {}, {}
    if type(given) ~= 'table' then return nil, 'BAD_OPTION' end
    for name in pairs(given) do
        if not known[name] then return nil, 'BAD_OPTION' end
    end
    for name, option in pairs(known) do
        local one = given[name]
        if one == nil then one = option.default or false end
        if one then
            one = tostring(one)
            if not option.values[one] then return nil, 'BAD_OPTION' end
        end
        out[name] = one
    end
    return out
end

local function extras(place, value)
    local given, known, out = value.extras or {}, place.extras or {}, {}
    if type(given) ~= 'table' then return nil, 'BAD_EXTRA' end
    for name, extra in pairs(known) do
        if extra.on then out[name] = true end
    end
    for k, v in pairs(given) do
        local name = type(k) == 'number' and v or k
        if not known[name] then return nil, 'BAD_EXTRA' end
        out[name] = nil
        if type(k) == 'number' or v then
            out[name] = true
        elseif known[name].on then
            out[name] = false -- kept, so that a choice can be given back as it is
        end
    end
    return out
end

local function color(place, value)
    local one = value.color
    if one == nil then return place.color end
    if math.type(one) ~= 'integer' or not place.colors or one < 0 or one > place.colors then return nil, 'BAD_COLOR' end
    return one
end

--- The choice that `value` (true, false, a look, or a table) means for a
--- place, or nil and a code.
function Plan.choice(id, value)
    local place = Places[id]
    if not place then return nil, 'NOT_FOUND' end
    if place.build and build > 0 and build < place.build then return nil, 'GAME_BUILD' end
    if value == false then return false end
    if value == true or value == nil then value = {} end
    if type(value) == 'string' then value = { look = value } end
    if type(value) ~= 'table' then return nil, 'INVALID_ARGUMENT' end
    local choice, code = {}, nil
    for name, read in pairs({ look = look, options = options, extras = extras, color = color }) do
        choice[name], code = read(place, value)
        if code then return nil, code end
    end
    return choice
end

--- Every map part and piece of furniture of a place, each true or false, and
--- the colour of what takes one.
function Plan.of(id, choice)
    local place, parts, sets, tints = Places[id], {}, {}, {}
    local function all(group)
        for _, one in pairs(group or {}) do
            add(parts, one.parts, false)
            add(sets, one.sets, false)
        end
    end
    local function show(one)
        add(parts, one.parts, true)
        add(sets, one.sets, true)
    end
    add(parts, place.without, false)
    all({ place })
    all(place.looks)
    all(place.extras)
    for _, option in pairs(place.options or {}) do all(option.values) end
    if not choice then return parts, sets, tints end

    show(place)
    if choice.look then show(place.looks[choice.look]) end
    for name, value in pairs(choice.options) do
        if value then show(place.options[name].values[value]) end
    end
    for name, on in pairs(choice.extras) do
        if on then show(place.extras[name]) end
    end
    for name, on in pairs(choice.extras) do
        for _, gone in ipairs(on and place.extras[name].without or {}) do
            if parts[gone] ~= nil then parts[gone] = false else sets[gone] = false end
        end
    end
    for _, name in ipairs(choice.color and place.tints or {}) do
        if sets[name] then tints[name] = choice.color end
    end
    return parts, sets, tints
end

--- What config.lua says about a place: a choice, or nil to leave it alone.
--- A mistake there gives the usual look, and a code after it.
function Plan.configured(id)
    local value = (Config.places or {})[id]
    if value == false or (value == nil and Places[id].off) then return nil end
    local choice, code = Plan.choice(id, value)
    if choice then return choice end
    return not Places[id].off and Plan.choice(id, true) or nil, code
end

local function equal(a, b)
    for name, value in pairs(a) do if b[name] ~= value then return false end end
    for name, value in pairs(b) do if a[name] ~= value then return false end end
    return true
end

--- Whether two choices (or nil) are the same.
function Plan.same(a, b)
    if type(a) ~= 'table' or type(b) ~= 'table' then return a == b end
    return a.look == b.look and a.color == b.color and equal(a.options, b.options) and equal(a.extras, b.extras)
end
