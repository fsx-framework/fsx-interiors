-- SPDX-License-Identifier: Apache-2.0
-- Short forms for the lists in shared/places. The game numbers most of its
-- furniture, so that a list is often one name and a count.
Places = {}
Make = {}

--- One look, value or extra that is this furniture.
function Make.sets(...) return { sets = { ... } } end

--- One look, value or extra that is these map parts.
function Make.parts(...) return { parts = { ... } } end

--- '1' to `count`: pattern 'set_floor_%d' or 'set_floor_%02d'. Furniture in
--- `also` comes with each of them.
function Make.numbered(pattern, count, also)
    local out = {}
    for i = 1, count do out[tostring(i)] = { sets = { pattern:format(i), also } } end
    return out
end

--- '1' to the count of the names, each with all before it: a stock that grows.
function Make.stages(...)
    local out, names = {}, { ... }
    for i = 1, #names do out[tostring(i)] = { sets = { table.unpack(names, 1, i) } } end
    return out
end

--- { name = furniture }, a name or a list, as values or extras. Those in
--- `on` are there unless somebody takes them away.
function Make.each(names, on)
    local out = {}
    for name, set in pairs(names or {}) do out[name] = { sets = type(set) == 'table' and set or { set } } end
    for name, set in pairs(on or {}) do out[name] = { sets = type(set) == 'table' and set or { set }, on = true } end
    return out
end

--- Adds places to the list.
function Make.places(list)
    for id, place in pairs(list) do
        assert(not Places[id], id)
        Places[id] = place
    end
end
