-- SPDX-License-Identifier: Apache-2.0
-- Ships, wrecks and other additions to the map by the updates of GTA Online,
-- in the form of map.lua.
local YACHT = { '', '_bar', '_bedrm', '_bridge', '_enginrm', '_lounge' }

local function yacht(name, lights)
    local parts = { lights }
    for _, room in ipairs(YACHT) do parts[#parts + 1] = name .. room end
    return parts
end

Make.places({
    aircraft_carrier = {
        label = 'Aircraft carrier', x = 3082.31, y = -4717.12, z = 15.26,
        parts = {
            'hei_carrier', 'hei_carrier_int1', 'hei_carrier_int2', 'hei_carrier_int3', 'hei_carrier_int4', 'hei_carrier_int5',
            'hei_carrier_int6', 'hei_carrier_lodlights',
        },
    },
    heist_yacht = {
        label = 'Yacht off the pier', x = -2043.97, y = -1031.58, z = 11.98,
        parts = yacht('hei_yacht_heist', 'hei_yacht_heist_lodlights'),
    },
    gunrunning_yacht = {
        label = 'Yacht off Paleto Bay', x = -1363.72, y = 6734.11, z = 2.45,
        parts = yacht('gr_heist_yacht2'),
    },
    north_yankton = {
        label = 'North Yankton', x = 3217.70, y = -4834.83, z = 111.82, off = true,
        parts = {
            'prologue01', 'prologue01c', 'prologue01d', 'prologue01e', 'prologue01f', 'prologue01g', 'prologue01h', 'prologue01i',
            'prologue01j', 'prologue01k', 'prologue01z', 'prologue02', 'prologue03', 'prologue03b', 'prologue04', 'prologue04b',
            'prologue05', 'prologue05b', 'prologue06', 'prologue06b', 'prologue06_int', 'prologue_occl', 'prologuerd', 'prologuerdb',
            'prologue_m2_door', 'des_protree_start',
        },
        look = 'grave_closed',
        looks = {
            grave_closed = Make.parts('prologue03_grv_cov'),
            grave_open = Make.parts('prologue03_grv_dug'),
            funeral = Make.parts('prologue03_grv_fun'),
        },
    },
    train_crash = {
        label = 'Train crash', x = 2630.60, y = 1458.14, z = 25.37, build = 2802,
        parts = { 'xm3_train_crash' }, off = true,
    },
    helicopter_crater = {
        label = 'Crater of a helicopter crash', x = -2761.00, y = 2716.00, z = 2.00, build = 2545,
        parts = { 'sf_heli_crater' }, off = true,
    },
    agency_billboards = {
        label = 'Billboards of 2021', x = -593.00, y = 273.00, z = 116.00, build = 2545,
        parts = { 'sf_billboards' },
    },
    pay_phones = {
        label = 'Pay phones of 2021', x = 23.00, y = 1716.00, z = 73.00, build = 2545,
        parts = { 'sf_phones' },
    },
    container_ship = {
        label = 'Container ship south of the docks', x = -344.43, y = -4062.83, z = 17.00, build = 3095,
        parts = { 'm23_2_cargoship', 'm23_2_cargoship_bridge' },
    },
    lifeguard_tower = {
        label = 'Way to the lifeguard tower', x = -1488.15, y = -1021.17, z = 5.00, build = 3095,
        parts = { 'm23_2_lifeguard_access' },
    },
    zancudo_carrier = {
        label = 'Aircraft carrier off Fort Zancudo', x = -3208.03, y = 3954.54, z = 14.00, build = 3258,
        parts = {
            'm24_1_carrier', 'm24_1_carrier_int1', 'm24_1_carrier_int2', 'm24_1_carrier_int3', 'm24_1_carrier_int4',
            'm24_1_carrier_int5', 'm24_1_carrier_int6', 'm24_1_carrier_ladders',
        },
    },
    pizza_signs = {
        label = 'Signs of Pizza This...', x = -496.00, y = -431.00, z = 54.00, build = 3258,
        parts = { 'm24_1_pizzasigns' },
    },
    hill_airstrip = {
        label = 'Airstrip in the hills', x = -2106.98, y = 1468.31, z = 282.00, build = 3407,
        parts = { 'm24_2_airstrip' },
    },
    zancudo_hangar_door = {
        label = 'Hangar door at Fort Zancudo', x = -2632.43, y = 2963.23, z = 8.50, build = 3407,
        parts = { 'm24_2_prop_m42_hangerdoor_02a' },
    },
    mansion_sites = {
        label = 'Building sites of the mansions', x = 636.00, y = 776.00, z = 204.00, build = 3570,
        parts = { 'm25_1_ch2_04_construction', 'm25_1_cs1_06e_construction' }, off = true,
    },
    shop_fronts = {
        label = 'Buildings of the update of June 2025', x = 866.00, y = -3200.00, z = 5.99, build = 3570,
        parts = { 'm25_1_bobcat', 'm25_1_garage', 'm25_1_quikpharma' },
    },
    knoway_sign = {
        label = 'KnoWay sign', x = -402.00, y = -413.00, z = 38.00, build = 3717,
        parts = { 'm25_2_knoway_sign' },
    },

    -- Corrections of the map by the updates themselves
    corrections_2022 = {
        label = 'Corrections of the updates of 2022', x = -50.00, y = -1099.00, z = 26.00, build = 2699,
        parts = { 'reh_simeonfix' },
    },
    corrections_2022_12 = {
        label = 'Corrections of December 2022', x = -302.00, y = 282.00, z = 89.00, build = 2802,
        parts = { 'xm3_collision_fixes', 'xm3_sum2_fix', 'xm3_security_fix' },
    },
    corrections_2023_06 = {
        label = 'Corrections of June 2023', x = 1746.00, y = 278.00, z = 24.00, build = 2944,
        parts = { 'm23_1_legacy_fixes' },
    },
    corrections_2023_12 = {
        label = 'Corrections of December 2023', x = -196.00, y = -1515.00, z = 25.00, build = 3095,
        parts = {
            'm23_2_legacy_fixes', 'm23_2_acp_collision_fixes_01', 'm23_2_acp_collision_fixes_02', 'm23_2_tug_collision',
            'm23_2_hei_yacht_collision_fixes', 'm23_2_vinewood_garage', 'm23_2_submarine_sand',
        },
    },
    corrections_2024_06 = {
        label = 'Corrections of June 2024', x = 84.00, y = 943.00, z = 33.00, build = 3258,
        parts = { 'm24_1_legacyfixes' },
    },
    corrections_2024_12 = {
        label = 'Corrections of December 2024', x = -781.00, y = 1174.00, z = 87.00, build = 3407,
        parts = { 'm24_2_legacy_fixes', 'm24_2_mp2024_02_additions' },
    },
    corrections_2025_06 = {
        label = 'Corrections of June 2025', x = 929.00, y = 1635.00, z = 35.00, build = 3570,
        parts = { 'm25_1_legacy_fixes', 'm25_1_mp2025_01_additions' },
    },
    corrections_2025_12 = {
        label = 'Corrections of December 2025', x = 0.00, y = 0.00, z = -100.00, build = 3717,
        parts = { 'm25_2_legacy_fixes' },
    },
})
