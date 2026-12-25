-- SPDX-License-Identifier: Apache-2.0
-- Company offices with their garages, agencies and warehouses, in the form
-- of map.lua.
local STYLES = {
    warm = '01a', classical = '01b', vintage = '01c', contrast = '02a', rich = '02b', cool = '02c',
    ice = '03a', conservative = '03b', polished = '03c',
}

-- What stands about in an office, in three amounts each.
local GOODS = {
    art = 'art', cigarettes = 'booze_cigs', fake_money = 'counterfeit', drugs = 'drugbags', statues = 'drugstatue',
    electronics = 'electronic', fur_coats = 'furcoats', gems = 'gems', guns = 'guns', ivory = 'ivory',
    watches = 'jewelwatch', medicine = 'med', pills = 'pills', silver = 'silver',
}

--- `room` is a point for the furniture, where x, y, z is also in the bounds of
--- another floor.
local function office(label, building, x, y, z, room)
    local looks, options, cash = {}, {}, {}
    for style, number in pairs(STYLES) do looks[style] = Make.parts(('ex_%s_office_%s'):format(building, number)) end
    for name, set in pairs(GOODS) do
        set = 'swag_' .. set
        options[name] = { values = Make.stages(set, set .. '2', set .. '3') }
    end
    for i = 1, 24 do cash[i] = ('cash_set_%02d'):format(i) end
    options.cash = { values = Make.stages(table.unpack(cash)) }
    return {
        label = label, x = x, y = y, z = z, rooms = room and { room }, look = 'rich', looks = looks, options = options,
        extras = Make.each({ drinks = 'office_booze', no_side_room = 'room_blocker' }, { chairs = 'office_chairs' }),
    }
end

--- One floor of the garage of an office. `n` is its number.
local function garage(label, part, n, x, y, z, off)
    return {
        label = ('%s, garage floor %d'):format(label, n), x = x, y = y, z = z, parts = { part }, off = off,
        look = 'concrete',
        looks = Make.each({
            concrete = 'garage_decor_01', plain = 'garage_decor_02', marble = 'garage_decor_03', wood = 'garage_decor_04',
        }),
        options = {
            light = { default = '1', values = Make.numbered('lighting_option%02d', 9) },
            number = { default = '1', values = Make.numbered('numbering_style%02d_n' .. n, 9) },
        },
    }
end

local function workshop(label, part, x, y, z)
    return {
        label = label .. ', workshop', x = x, y = y, z = z, parts = { part },
        options = { floor = { values = Make.numbered('floor_vinyl_%02d', 19) } },
    }
end

local ARCADIUS, MAZE, LOM, WEST = 'Arcadius Business Center', 'Maze Bank Tower', 'Lom Bank West', 'Maze Bank West'

Make.places({
    arcadius_office = office(ARCADIUS, 'dt1_02', -141.20, -620.91, 168.82),
    maze_bank_office = office(MAZE, 'dt1_11', -75.85, -826.99, 243.39),
    lom_bank_office = office(LOM, 'sm_13', -1579.76, -565.07, 108.52),
    maze_west_office = office(WEST, 'sm_15', -1392.67, -480.47, 72.04, { -1391.67, -480.47, 70.04 }),

    -- The floors 2 and 3 of the last three stand partly where floor 1 is
    arcadius_garage_1 = garage(ARCADIUS, 'imp_dt1_02_cargarage_a', 1, -191.01, -579.14, 135.00),
    arcadius_garage_2 = garage(ARCADIUS, 'imp_dt1_02_cargarage_b', 2, -117.50, -568.11, 135.00),
    arcadius_garage_3 = garage(ARCADIUS, 'imp_dt1_02_cargarage_c', 3, -136.08, -630.19, 135.00),
    maze_bank_garage_1 = garage(MAZE, 'imp_dt1_11_cargarage_a', 1, -84.22, -823.09, 221.00),
    maze_bank_garage_2 = garage(MAZE, 'imp_dt1_11_cargarage_b', 2, -69.86, -824.75, 221.00, true),
    maze_bank_garage_3 = garage(MAZE, 'imp_dt1_11_cargarage_c', 3, -80.43, -813.25, 221.00, true),
    lom_bank_garage_1 = garage(LOM, 'imp_sm_13_cargarage_a', 1, -1581.11, -567.25, 85.50),
    lom_bank_garage_2 = garage(LOM, 'imp_sm_13_cargarage_b', 2, -1568.74, -562.05, 85.50, true),
    lom_bank_garage_3 = garage(LOM, 'imp_sm_13_cargarage_c', 3, -1563.56, -574.43, 85.50, true),
    maze_west_garage_1 = garage(WEST, 'imp_sm_15_cargarage_a', 1, -1388.84, -478.74, 56.10),
    maze_west_garage_2 = garage(WEST, 'imp_sm_15_cargarage_b', 2, -1388.86, -478.76, 48.10, true),
    maze_west_garage_3 = garage(WEST, 'imp_sm_15_cargarage_c', 3, -1374.68, -474.36, 56.10, true),

    arcadius_workshop = workshop(ARCADIUS, 'imp_dt1_02_modgarage', -146.62, -596.63, 166.00),
    maze_bank_workshop = workshop(MAZE, 'imp_dt1_11_modgarage', -73.90, -821.62, 284.00),
    lom_bank_workshop = workshop(LOM, 'imp_sm_13_modgarage', -1578.02, -576.43, 104.20),
    maze_west_workshop = workshop(WEST, 'imp_sm_15_modgarage', -1391.24, -473.96, 77.20),

    vehicle_warehouse = {
        label = 'Vehicle warehouse', x = 994.59, y = -3002.59, z = -39.65,
        look = 'basic',
        looks = Make.each({ basic = 'basic_style_set', branded = 'branded_style_set', urban = 'urban_style_set' }),
        extras = Make.each({ blocked_door = 'door_blocker' }, { floor_hatch = 'car_floor_hatch' }),
    },
    vehicle_warehouse_cellar = {
        label = 'Cellar of the vehicle warehouse', x = 969.54, y = -3000.41, z = -48.65,
        options = { pumps = { values = Make.stages('pump_01', 'pump_02', 'pump_03', 'pump_04', 'pump_05', 'pump_06', 'pump_07', 'pump_08') } },
    },
    warehouse = {
        label = 'Special cargo warehouse of 2022', x = 850.00, y = -3000.00, z = -50.00, build = 2699,
        look = 'style_1',
        looks = Make.each({
            style_1 = 'entity_set_style_1', style_2 = 'entity_set_style_2', style_3 = 'entity_set_style_3',
            style_4 = 'entity_set_style_4', style_5 = 'entity_set_style_5',
        }),
    },
    vehicle_storage = {
        label = 'Vehicle storage of 2022', x = 800.00, y = -3000.00, z = -70.00, build = 2699,
        sets = { 'entity_set_tint_options' },
        options = { light = { default = '1', values = Make.numbered('entity_set_light_option_%d', 3) } },
        extras = Make.each({}, { office = 'entity_set_office' }),
        tints = { 'entity_set_tint_options' }, colors = 9, color = 1,
    },
})

-- Agencies
local MISSIONS = {
    golf_intro = 'golf_intro', setup = 'setup', nightclub = 'nightclub', yacht = 'yacht', promoter = 'promoter',
    limousine_photo = 'limo_photo', limousine_wallet = 'limo_wallet', the_way = 'the_way', billionaire = 'billionaire',
    families = 'families', ballas = 'ballas', hood = 'hood', fire_booth = 'fire_booth', fifty = '50', taxi = 'taxi',
    gone_golfing = 'gone_golfing', motel = 'motel', construction = 'construction', hit_list = 'hit_list', tuner = 'tuner',
    attack = 'attack', vehicles = 'vehicles', trip_1 = 'trip_01', trip_2 = 'trip_02', trip_3 = 'trip_03',
}

local function agency(label, building, x, y, z)
    local souvenirs = {}
    for name, set in pairs(MISSIONS) do souvenirs[name] = 'entity_set_m_' .. set end
    local extras = Make.each(souvenirs, {
        moving_boxes = 'entity_set_moving', spare_seats = 'entity_set_spare_seats',
        seats = 'entity_set_player_seats', desk = 'entity_set_player_desk',
    })
    extras.moving_boxes.on = nil
    return {
        label = 'Agency ' .. label, x = x, y = y, z = z, build = 2545,
        parts = { 'sf_fixeroffice_' .. building, 'sf_plaque_' .. building },
        look = 'office',
        looks = Make.each({ office = 'entity_set_standard_office', armoury = 'entity_set_armoury' }),
        sets = { 'entity_set_tint_ag' },
        options = {
            wallpaper = { default = '8', values = Make.numbered('entity_set_wpaper_%d', 9) },
            art = { default = '1', values = Make.numbered('entity_set_art_%d', 3) },
            records = { default = '1', values = Make.numbered('entity_set_disc_%02d', 6) },
        },
        extras = extras,
        tints = { 'entity_set_tint_ag' }, colors = 9, color = 1,
    }
end

Make.places({
    hawick_agency = agency('in Hawick', 'hw1_08', 384.81, -60.73, 102.36),
    rockford_agency = agency('in Rockford Hills', 'bh1_05', -1020.29, -427.30, 62.86),
    little_seoul_agency = agency('in Little Seoul', 'kt1_08', -589.48, -716.53, 112.01),
    vespucci_agency = agency('at the Vespucci Canals', 'kt1_05', -1003.91, -759.60, 60.89),
    agency_garage = {
        label = 'Garage of an agency', x = -1071.83, y = -77.96, z = -95.00, build = 2545,
        sets = { 'entity_set_tints' },
        options = {
            wallpaper = { default = '7', values = Make.numbered('entity_set_wallpaper_%02d', 9) },
            art = { values = Make.numbered('entity_set_art_%d', 3) },
        },
        extras = Make.each({ workshop_wall = 'entity_set_workshop_wall' }, { workshop_lights = 'entity_set_workshop_lights' }),
        tints = { 'entity_set_tints' }, colors = 9, color = 1,
    },
    record_studio = {
        label = 'Record A Studios', x = -1010.22, y = -52.21, z = -100.00, build = 2545,
        look = 'normal',
        looks = {
            normal = Make.sets('entity_set_default'),
            shoot_out = Make.sets('entity_set_fix_stu_ext_p1'),
            shoot_out_later = Make.sets('entity_set_fix_stu_ext_p3a1'),
            trip = Make.sets('entity_set_fix_trip1_int_p2'),
        },
        extras = Make.each({ fire = 'entity_set_fire' }),
    },
    studio_roof = {
        label = 'Roof of the record studio', x = -854.19, y = -225.73, z = 60.00, build = 2545,
        parts = { 'sf_musicrooftop' },
    },
})
