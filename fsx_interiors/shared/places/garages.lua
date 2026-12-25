-- SPDX-License-Identifier: Apache-2.0
-- Garages, workshops and the car meet, in the form of map.lua.
local styles = {}
for i = 1, 9 do styles['style_' .. i] = Make.sets('entity_set_style_' .. i) end

local function lift(n)
    local set = ('set_car_lift_%02d_'):format(n)
    return { default = 'up', values = Make.each({ up = set .. 'up', down = set .. 'down' }) }
end

Make.places({
    auto_shop = {
        label = 'Auto shop', x = -1350.00, y = 160.00, z = -100.00, build = 2372,
        parts = {
            'tr_tuner_shop_burton', 'tr_tuner_shop_mesa', 'tr_tuner_shop_mission', 'tr_tuner_shop_rancho', 'tr_tuner_shop_strawberry',
        },
        look = 'style_9', looks = styles,
        sets = { 'entity_set_tints' },
        options = {
            bedroom = { default = 'furnished', values = Make.each({ furnished = 'entity_set_bedroom', empty = 'entity_set_bedroom_empty' }) },
            lift = { default = '1', values = Make.stages('entity_set_car_lift_default', 'entity_set_car_lift_purchase') },
            table = { default = 'plain', values = Make.each({ plain = 'entity_set_def_table', plans = 'entity_set_table' }) },
        },
        extras = Make.each({
            boxes = 'entity_set_box_clutter', cabinets = 'entity_set_cabinets', blackboard = 'entity_set_chalkboard', container = 'entity_set_container',
            seats = 'entity_set_cut_seats', bombs = 'entity_set_bombs', hard_drive = 'entity_set_drive', engine_computer = 'entity_set_ecu',
            iaa_plans = 'entity_set_iaa', jammers = 'entity_set_jammers', laptop = 'entity_set_laptop', light_box = 'entity_set_lightbox',
            meth_lab_plans = 'entity_set_methlab', number_plate = 'entity_set_plate', scope = 'entity_set_scope', thermite = 'entity_set_thermal',
            train_plans = 'entity_set_train', virus = 'entity_set_virus',
        }),
        tints = { 'entity_set_tints' }, colors = 9, color = 1,
    },
    car_meet = {
        label = 'Los Santos Car Meet', x = -2000.00, y = 1113.21, z = -27.36, build = 2372,
        parts = { 'tr_tuner_meetup', 'tr_tuner_race_line' },
        options = {
            light = { default = 'better', values = Make.each({ better = 'entity_set_meet_lights', cheap = 'entity_set_meet_lights_cheap' }) },
            track_light = { default = 'better', values = Make.each({ better = 'entity_set_test_lights', cheap = 'entity_set_test_lights_cheap' }) },
        },
        extras = Make.each({
            visitors = 'entity_set_meet_crew', track_crew = 'entity_set_test_crew', time_trial = 'entity_set_time_trial', stand = 'entity_set_player',
        }),
    },
    eclipse_garage = {
        label = 'Garage on Eclipse Boulevard', x = 519.25, y = -2618.79, z = -50.00, build = 2802,
        parts = { 'xm3_garage_fix' },
        look = 'immaculate',
        looks = Make.each({ immaculate = 'entity_set_shell_01', industrial = 'entity_set_shell_02', indulgent = 'entity_set_shell_03' }),
        sets = { 'entity_set_tint_01' },
        options = { number = { default = '1', values = Make.numbered('entity_set_numbers_%02d', 5) } },
        tints = { 'entity_set_tint_01' }, colors = 12, color = 1,
    },
    vinewood_car_club = {
        label = 'Vinewood Car Club', x = 1202.41, y = -3251.25, z = -50.00, build = 2944,
        parts = { 'm23_1_garage' },
        look = 'show',
        looks = {
            show = Make.sets('entity_set_plus', 'entity_set_backdrop_frames', 'entity_set_signs'),
            plain = Make.sets('entity_set_no_plus'),
        },
        extras = Make.each({}, { stairs = 'entity_set_stairs' }),
    },
    salvage_yard = {
        label = 'Salvage yard', x = 1077.28, y = -2274.88, z = -50.00, build = 3095,
        parts = { 'm23_2_sp1_03_reds', 'm23_2_sc1_03_reds', 'm23_2_id2_04_reds', 'm23_2_cs1_05_reds', 'm23_2_cs4_11_reds' },
        look = 'basic',
        looks = {
            basic = Make.sets('set_mechanic_basic', 'set_safe_basic'),
            better = Make.sets('set_mechanic_upgrade', 'set_safe_upgrade'),
        },
        sets = { 'set_tint_b' },
        options = { lift_1 = lift(1), lift_2 = lift(2) },
        tints = { 'set_tint_b' }, colors = 9, color = 1,
    },
    cartel_garage = {
        label = 'Garage of the cartel', x = 1220.13, y = -2277.84, z = -50.00, build = 3095,
        sets = { 'mp2023_02_dlc_int_6_cb' },
    },
})
