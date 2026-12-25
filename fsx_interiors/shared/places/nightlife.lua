-- SPDX-License-Identifier: Apache-2.0
-- Nightclubs, casino and arcade, in the form of map.lua.
local CLUB = 'int01_ba_'

--- The lights over a dance floor: four kinds, in four settings each.
local function lights(kind)
    return { values = Make.numbered('dj_%02d_lights_0' .. kind, 4) }
end

local function club(place)
    local o = place.options
    o.droplets, o.neon, o.bands, o.lasers = lights(1), lights(2), lights(3), lights(4)
    o.speakers = { default = 'better', values = Make.each({
        basic = CLUB .. 'equipment_setup', better = { CLUB .. 'equipment_setup', CLUB .. 'equipment_upgrade' },
    }) }
    o.bands.default = '1'
    return place
end

--- The outside of a nightclub: ropes at the door and a poster.
local function door(label, n, x, y, z)
    local poster = {}
    for name, part in pairs({ dixon = 'dixon', the_blessed_madonna = 'madonna', solomun = 'solomun', tale_of_us = 'taleofus', for_sale = 'forsale' }) do
        poster[name] = Make.parts(('ba_case%d_%s'):format(n, part))
    end
    return {
        label = 'Nightclub door ' .. label, x = x, y = y, z = z, off = true,
        parts = { 'ba_barriers_case' .. n }, options = { poster = { values = poster } },
    }
end

local MURALS = {
    edgy = 1, stripes = 2, cute = 3, thoughts = 4, forever = 5, wireframe = 6, colours = 7, realm = 8,
}
local mural = {}
for name, n in pairs(MURALS) do
    mural[name] = Make.sets(('entity_set_mural_option_%02d'):format(n), ('entity_set_mural_neon_option_%02d'):format(n))
end

local TROPHY = 'entity_set_arcade_set_trophy_'
local arcade = {
    claw = TROPHY .. 'claw', love_meter = TROPHY .. 'love', fortune_teller = TROPHY .. 'teller', gunner = TROPHY .. 'gunner',
    king = TROPHY .. 'king', racer = TROPHY .. 'racer', patriot = TROPHY .. 'patriot', monkey = TROPHY .. 'monkey',
    brawler = TROPHY .. 'brawler', retro = TROPHY .. 'retro', strife = TROPHY .. 'strife', street = 'entity_set_arcade_set_streetx4',
}
for i = 1, 9 do arcade['plush_' .. i] = ('entity_set_plushie_%02d'):format(i) end

Make.places({
    nightclub = club({
        label = 'Nightclub', x = -1604.66, y = -3012.58, z = -78.00,
        look = 'edgy',
        looks = {
            traditional = Make.sets(CLUB .. 'style01', CLUB .. 'style01_podium', CLUB .. 'trad_lights'),
            edgy = Make.sets(CLUB .. 'style02', CLUB .. 'style02_podium'),
            glamorous = Make.sets(CLUB .. 'style03', CLUB .. 'style03_podium'),
        },
        options = {
            name = { default = 'galaxy', values = Make.each({
                galaxy = CLUB .. 'clubname_01', studio = CLUB .. 'clubname_02', omega = CLUB .. 'clubname_03',
                technologie = CLUB .. 'clubname_04', gefangnis = CLUB .. 'clubname_05', maisonette = CLUB .. 'clubname_06',
                tonys = CLUB .. 'clubname_07', palace = CLUB .. 'clubname_08', paradise = CLUB .. 'clubname_09',
            }) },
            turntables = { default = '1', values = Make.numbered(CLUB .. 'dj%02d', 4) },
            drinks = { default = '3', values = Make.stages(CLUB .. 'booze_01', CLUB .. 'booze_02', CLUB .. 'booze_03') },
        },
        extras = Make.each({
            mess = CLUB .. 'clutter', work_lamps = CLUB .. 'worklamps', van = CLUB .. 'deliverytruck', dry_ice = CLUB .. 'dry_ice',
            globe = CLUB .. 'trophy01', battle_trophy = CLUB .. 'trophy02', dancer_trophy = CLUB .. 'trophy03', chest = CLUB .. 'trophy04',
            ammunition = CLUB .. 'trophy05', meth = CLUB .. 'trophy07', documents = CLUB .. 'trophy08', weed = CLUB .. 'trophy09',
            cocaine = CLUB .. 'trophy10', fake_money = CLUB .. 'trophy11',
        }, {
            bar = CLUB .. 'bar_content', security = CLUB .. 'security_upgrade', roof_lights = CLUB .. 'lightgrid_01',
            screen = { CLUB .. 'screen', CLUB .. 'lights_screen' },
        }),
        tints = { CLUB .. 'trophy01', CLUB .. 'trophy02', CLUB .. 'trophy03' }, colors = 2, color = 2,
    }),
    nightclub_store = {
        label = 'Warehouse under the nightclub', x = -1505.78, y = -3012.59, z = -80.00,
        look = 'floor_5',
        looks = Make.each({
            floor_1 = 'int02_ba_floor01', floor_2 = 'int02_ba_floor02', floor_3 = 'int02_ba_floor03',
            floor_4 = 'int02_ba_floor04', floor_5 = 'int02_ba_floor05',
        }),
        extras = Make.each({
            truck_workshop = 'int02_ba_truckmod', no_garage = 'int02_ba_garage_blocker', no_store = 'int02_ba_storage_blocker',
            mess = 'int02_ba_clutterstuff',
        }, { desk = 'int02_ba_deskpc', equipment = 'int02_ba_equipment_upgrade' }),
    },
    music_locker = club({
        label = 'The Music Locker', x = 1550.00, y = 250.00, z = -50.00, build = 2189,
        sets = { CLUB .. 'style02_podium' },
        options = {
            turntables = { default = '1', values = Make.each({
                ['1'] = CLUB .. 'dj01', ['2'] = CLUB .. 'dj02', ['3'] = CLUB .. 'dj03', ['4'] = CLUB .. 'dj04',
                palms_trax = CLUB .. 'dj_palms_trax', keinemusik = CLUB .. 'dj_keinemusik', moodymann = CLUB .. 'dj_moodyman',
            }) },
            poster = { default = 'keinemusik', values = {
                palms_trax = Make.parts('h4_clubposter_palmstraxx'), keinemusik = Make.parts('h4_clubposter_keinemusik'),
                moodymann = Make.parts('h4_clubposter_moodymann'),
            } },
        },
        extras = Make.each({ dry_ice = CLUB .. 'dry_ice' }, {
            bar = CLUB .. 'bar_content', security = CLUB .. 'security_upgrade', screen = CLUB .. 'lights_screen', back_screen = CLUB .. 'screen',
        }),
    }),

    nightclub_door_la_mesa = door('in La Mesa', 0, 757.01, -1332.11, 27.28),
    nightclub_door_mission_row = door('in Mission Row', 1, 345.77, -978.75, 29.38),
    nightclub_door_strawberry = door('in Strawberry', 2, -120.91, -1260.49, 29.31),
    nightclub_door_west_vinewood = door('in West Vinewood', 3, 5.53, 221.35, 107.67),
    nightclub_door_cypress_flats = door('in Cypress Flats', 4, 871.47, -2099.57, 30.38),
    nightclub_door_del_perro = door('in Del Perro', 5, -1283.38, -649.92, 26.63),
    nightclub_door_airport = door('at the airport', 6, -676.63, -2458.25, 13.94),
    nightclub_door_elysian = door('on Elysian Island', 7, 195.53, -3167.39, 5.79),
    nightclub_door_vinewood = door('in Downtown Vinewood', 8, 373.03, 252.13, 102.91),
    nightclub_door_vespucci = door('at the Vespucci Canals', 9, -1174.85, -1152.30, 5.56),

    casino = {
        label = 'Diamond Casino', x = 1100.00, y = 220.00, z = -50.00, build = 2060,
        parts = {
            'vw_casino_main', 'vw_casino_garage', 'vw_casino_carpark', 'hei_dlc_windows_casino', 'hei_dlc_casino_aircon',
            'vw_dlc_casino_door', 'hei_dlc_casino_door',
        },
        look = 'normal',
        looks = Make.each({ normal = 'casino_manager_default', gym = 'casino_manager_workout' }),
    },
    casino_vault = {
        label = 'Vault of the casino', x = 2488.35, y = -267.36, z = -71.65, build = 2189,
        look = 'closed',
        looks = Make.each({ closed = 'set_vault_door_closed', open = 'set_vault_door', broken = 'set_vault_door_broken' }),
        sets = { 'set_vault_dressing' },
        options = {
            loot = { values = Make.each({
                cash = { 'set_vault_cash_01', 'set_vault_cash_02' }, gold = { 'set_vault_gold_01', 'set_vault_gold_02' },
                art = { 'set_vault_art_01', 'set_vault_art_02' }, diamonds = { 'set_vault_diamonds_01', 'set_vault_diamonds_02' },
            }) },
        },
    },
    arcade = {
        label = 'Arcade', x = 2732.00, y = -380.00, z = -50.00, build = 2189,
        look = 'normal',
        looks = {
            normal = Make.sets('entity_set_constant_geometry'),
            run_down = Make.sets('entity_set_arcade_set_derelict', 'entity_set_arcade_set_derelict_carpet'),
            cleaned_up = Make.sets('entity_set_arcade_set_derelict_clean_up', 'entity_set_arcade_set_derelict_carpet'),
        },
        options = {
            ceiling = { default = 'flat', values = Make.each({
                flat = 'entity_set_arcade_set_ceiling_flat', mirror = 'entity_set_arcade_set_ceiling_mirror', beams = 'entity_set_arcade_set_ceiling_beams',
            }) },
            mural = { default = 'forever', values = mural },
            floor = { default = '1', values = Make.numbered('entity_set_floor_option_%02d', 8) },
        },
        extras = Make.each(arcade, {
            cabinets = TROPHY .. 'cabs', cables = 'entity_set_arcade_set_plugs_cables',
            television = 'entity_set_big_screen', screens = 'entity_set_screens',
        }),
    },
    arcade_cellar = {
        label = 'Cellar of the arcade', x = 2710.00, y = -360.78, z = -56.00, build = 2189,
        look = 'furnished',
        looks = Make.each({ furnished = { 'set_plan_setup', 'set_plan_wall' }, empty = 'set_plan_pre_setup' }),
        options = {
            bedroom = { default = 'gone', values = Make.each({ there = 'set_plan_bed', gone = 'set_plan_no_bed' }) },
        },
        extras = Make.each({
            garage = 'set_plan_garage', mechanic = 'set_plan_mechanic', hacker = 'set_plan_hacker', weapons = 'set_plan_weapons',
            vault_door = 'set_plan_vault', casino_model = 'set_plan_casino', plans = 'set_plan_plans', notes = 'set_plan_scribbles',
            cockroaches = 'set_plan_cockroaches', street_cabinets = 'set_plan_arcade_x4',
        }, { computer = 'set_plan_computer', keypad = 'set_plan_keypad' }),
    },
})
