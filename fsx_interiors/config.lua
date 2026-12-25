-- SPDX-License-Identifier: Apache-2.0
-- docs/place-list.md has every place with its looks, options and extras.
Config = {}

-- What differs from the list:
--   place = false                    leave it alone, for a map of your own
--   place = true                     load a place that is off in the list
--   place = 'look'                   another look
--   place = {
--       look = 'look', options = { option = 'value' },
--       extras = { 'extra' },        -- or { extra = false } to take one away
--       color = 2,
--   }
Config.places = {
    -- hospital = false,
    -- farm = 'burnt',
    -- michael_house = { look = 'normal', extras = { 'film_poster' } },
}

-- Places of your own, in the same form as in shared/places/map.lua:
Config.own = {
    -- my_place = {
    --     label = 'My place', x = 0.0, y = 0.0, z = 72.0,
    --     parts = { 'name_of_the_map_part' },
    -- },
}
