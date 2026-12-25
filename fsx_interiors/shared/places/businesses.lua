-- SPDX-License-Identifier: Apache-2.0
-- Clubhouses, labs and other businesses, in the form of map.lua.
local function stock(set) return { values = Make.stages(set .. '1', set .. '2', set .. '3') } end
local function pile(set) return { values = Make.each({ small = set .. '_small', medium = set .. '_medium', large = set .. '_large' }) } end

local function clubhouse(label, x, y, z, options)
    options.walls = { default = 'plain', values = Make.each({ brick = 'walls_01', plain = 'walls_02' }) }
    options.furniture = { default = '1', values = Make.numbered('furnishings_%02d', 2) }
    options.decoration = { default = '1', values = Make.numbered('decorative_%02d', 2) }
    options.mural = { default = '1', values = Make.numbered('mural_%02d', 9) }
    options.gun_locker = { default = 'gone', values = Make.each({ there = 'gun_locker', gone = 'no_gun_locker' }) }
    options.workshop = { default = 'gone', values = Make.each({ there = 'mod_booth', gone = 'no_mod_booth' }) }
    return {
        label = label, x = x, y = y, z = z, options = options,
        tints = { 'walls_01', 'walls_02', 'furnishings_01', 'furnishings_02' }, colors = 9, color = 3,
    }
end

--- The nine beds of the weed farm: how far the plants are, 1 to 3.
local function beds()
    local plants, basic, better, hoses = {}, {}, {}, {}
    for _, bed in ipairs({ 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i' }) do
        for stage = 1, 3 do
            plants[stage] = plants[stage] or {}
            table.insert(plants[stage], ('weed_growth%s_stage%d'):format(bed, stage))
        end
        basic[#basic + 1] = ('light_growth%s_stage23_standard'):format(bed)
        better[#better + 1] = ('light_growth%s_stage23_upgrade'):format(bed)
        hoses[#hoses + 1] = 'weed_hose' .. bed
    end
    return Make.each({ ['1'] = plants[1], ['2'] = plants[2], ['3'] = plants[3] }), Make.each({ basic = basic, better = better }), hoses
end
local plants, lamps, hoses = beds()

local function dryer(letter)
    local set = 'dryer' .. letter
    return { default = 'on', values = Make.each({ on = set .. '_on', off = set .. '_off', open = set .. '_open' }) }
end

local function money(size)
    local set = 'counterfeit_cashpile' .. size
    return { values = Make.stages(set .. 'a', set .. 'b', set .. 'c', set .. 'd') }
end

local clubhouse_2 = clubhouse('Clubhouse with one floor', 998.48, -3164.71, -38.91, {
    meth = pile('meth'), cash = pile('cash'), weed = pile('weed'), cocaine = pile('coke'),
    fake_money = pile('counterfeit'), documents = pile('id'),
})
clubhouse_2.sets = { 'lower_walls_default' }
table.insert(clubhouse_2.tints, 'lower_walls_default')

Make.places({
    clubhouse_1 = clubhouse('Clubhouse with two floors', 1107.04, -3157.40, -37.52, {
        meth = stock('meth_stash'), cash = stock('cash_stash'), weed = stock('weed_stash'), cocaine = stock('coke_stash'),
        fake_money = stock('counterfeit_stash'), documents = stock('id_stash'),
    }),
    clubhouse_2 = clubhouse_2,

    meth_lab = {
        label = 'Meth lab', x = 1009.50, y = -3196.60, z = -39.00,
        look = 'basic',
        looks = {
            empty = Make.sets('meth_lab_empty'),
            basic = Make.sets('meth_lab_basic', 'meth_lab_setup'),
            better = Make.sets('meth_lab_upgrade', 'meth_lab_setup'),
        },
        extras = Make.each({ security = 'meth_lab_security_high', production = 'meth_lab_production' }),
    },
    weed_farm = {
        label = 'Weed farm', x = 1051.49, y = -3196.54, z = -39.15,
        look = 'basic',
        looks = Make.each({ basic = 'weed_standard_equip', better = 'weed_upgrade_equip' }),
        options = {
            security = { default = 'low', values = Make.each({ low = 'weed_low_security', high = 'weed_security_upgrade' }) },
            plants = { default = '3', values = plants },
            lamps = { default = 'basic', values = lamps },
        },
        extras = Make.each({ production = 'weed_production', drying = 'weed_drying', hoses = hoses },
            { chairs = 'weed_chairs', fans = 'weed_set_up' }),
    },
    cocaine_lab = {
        label = 'Cocaine lab', x = 1093.60, y = -3196.60, z = -39.00,
        look = 'basic',
        looks = {
            empty = {},
            basic = Make.sets('set_up', 'equipment_basic', 'coke_press_basic', 'production_basic', 'table_equipment'),
            better = Make.sets('set_up', 'equipment_upgrade', 'coke_press_upgrade', 'production_upgrade', 'table_equipment_upgrade'),
        },
        options = {
            security = { default = 'low', values = Make.each({ low = 'security_low', high = 'security_high' }) },
            tables = { values = Make.stages('coke_cut_01', 'coke_cut_02', 'coke_cut_03', 'coke_cut_04', 'coke_cut_05') },
        },
    },
    fake_money_factory = {
        label = 'Fake money factory', x = 1121.90, y = -3195.34, z = -40.40,
        look = 'basic',
        looks = Make.each({
            basic = 'counterfeit_standard_equip_no_prod', basic_running = 'counterfeit_standard_equip',
            better = 'counterfeit_upgrade_equip_no_prod', better_running = 'counterfeit_upgrade_equip',
        }),
        options = {
            security = { default = 'low', values = Make.each({ low = 'counterfeit_low_security', high = 'counterfeit_security' }) },
            dryer_1 = dryer('a'), dryer_2 = dryer('b'), dryer_3 = dryer('c'), dryer_4 = dryer('d'),
            tens = money('10'), twenties = money('20'), hundreds = money('100'),
        },
        extras = Make.each({ cutter = 'money_cutter' }, { furniture = 'counterfeit_setup', chairs = 'special_chairs' }),
    },
    document_office = {
        label = 'Forged documents office', x = 1165.00, y = -3196.60, z = -39.01,
        look = 'basic',
        looks = Make.each({ basic = 'interior_basic', better = 'interior_upgrade' }),
        options = {
            equipment = { default = 'basic', values = Make.each({ basic = 'equipment_basic', better = 'equipment_upgrade' }) },
            security = { default = 'low', values = Make.each({ low = 'security_low', high = 'security_high' }) },
        },
        extras = Make.each({ mess = 'clutter', production = 'production' },
            { furniture = 'set_up', chairs = { 'chair01', 'chair02', 'chair03', 'chair04', 'chair05', 'chair06', 'chair07' } }),
    },
    lockup_meth_lab = {
        label = 'Meth labs of 2021', x = 982.00, y = -143.00, z = -50.00, build = 2372,
        rooms = { { 982.0, -143.0, -50.0 }, { 1210.0, 1857.0, -50.0 }, { 1569.0, -2130.0, -50.0 }, { 839.0, 2176.0, -50.0 } },
        sets = { 'tintable_walls' }, tints = { 'tintable_walls' }, colors = 9, color = 3,
    },
    acid_lab = {
        label = 'Acid lab', x = 483.43, y = -2625.07, z = -50.00, build = 2802,
        options = {
            products = { values = Make.stages('set_product_01', 'set_product_02', 'set_product_03', 'set_product_04', 'set_product_05') },
            supplies = { values = Make.stages('set_supplies_01', 'set_supplies_02', 'set_supplies_03', 'set_supplies_04', 'set_supplies_05') },
        },
        extras = Make.each({ better_equipment = 'set_equipment_upgrade' }),
    },
    freakshop = {
        label = 'The Freakshop', x = 570.97, y = -420.07, z = -70.00, build = 2802,
        parts = { 'xm3_warehouse', 'xm3_warehouse_grnd' },
        look = 'door_closed',
        looks = Make.each({ door_closed = 'entity_set_roller_door_closed', door_open = 'entity_set_roller_door_open' }),
    },
    car_wash_office = {
        label = 'Hands On Car Wash', x = 26.07, y = -1398.98, z = -75.00, build = 3570,
        parts = { 'm25_1_carwash' }, sets = { 'set_carwash_tints' },
        tints = { 'set_carwash_tints' }, colors = 9, color = 1,
    },
    front_office = {
        label = 'Office of Higgins Helitours or Smoke on the Water', x = -1160.49, y = -1538.93, z = -50.00, build = 3570,
        parts = { 'm25_1_helitours', 'm25_1_smokeonthewater' },
        look = 'helitours',
        looks = {
            helitours = Make.sets('set_heli', 'set_heli_tint'),
            smoke_on_the_water = Make.sets('set_smoke', 'set_smoke_tint'),
        },
        tints = { 'set_heli_tint', 'set_smoke_tint' }, colors = 9, color = 1,
    },
    bail_office = {
        label = 'Bail office', x = 565.89, y = -2688.76, z = -50.00, build = 3258,
        parts = {
            'm24_1_bailoffice_davis', 'm24_1_bailoffice_delperro', 'm24_1_bailoffice_missionrow',
            'm24_1_bailoffice_paletobay', 'm24_1_bailoffice_vinewood',
        },
        look = 'vintage',
        looks = Make.each({ vintage = 'set_style_01', patterns = 'set_style_02', teak = 'set_style_03' }),
        options = {
            staff = { default = 'none', values = Make.each({ none = 'set_no_staff', hired = 'set_staff_upgrade' }) },
            gun_safe = { default = 'gone', values = Make.each({ gone = 'set_gunsafe_off', there = 'set_gunsafe_on' }) },
        },
        extras = Make.each({
            plaque = 'set_trophy_10x', badge = 'set_trophy_24x', handcuffs = 'set_trophy_100x', plant = 'set_new_plant',
        }),
    },
    garment_factory = {
        label = 'Cellar of the garment factory', x = 752.31, y = -997.24, z = -47.00, build = 3407,
        parts = { 'm24_2_garment_factory' },
        extras = Make.each({
            egg = 'set_pent_rob_egg', idol_1 = 'set_pent_rob_idol_01', idol_2 = 'set_pent_rob_idol_02', scarab = 'set_zanc_scarab',
            hard_drive = 'set_whistle_drive', cargo_plane = 'set_cargo', sonar = 'set_sonar', malware = 'set_malware_drive',
            controller = 'set_rc_controller', thermite = 'set_thermal', smart_key = 'set_smartkey', drone = 'set_pent_drone',
            emp = 'set_pent_emp', armour = 'set_zanc_armor', key_card = 'set_zanc_keycard',
        }),
    },
    airfield_office = {
        label = 'Office in the hangar at McKenzie Field', x = 2149.71, y = 4787.76, z = -47.00, build = 3407,
        parts = { 'm24_2_hanger_additions' },
        extras = Make.each({
            bed = 'set_bed', laptop = 'set_laptop', ammunition = 'set_ammo', plans = 'set_intel', weapons = 'set_weapons', drinks = 'set_24_2',
        }),
    },
})
