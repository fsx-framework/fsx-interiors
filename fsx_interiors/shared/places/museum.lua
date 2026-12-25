-- SPDX-License-Identifier: Apache-2.0
-- The Kortz Center and what is under it, in the form of map.lua.
local BUILD = 3889

Make.places({
    kortz_center = {
        label = 'Kortz Center', x = -2242.16, y = 270.78, z = 173.50, build = BUILD,
        parts = {
            'm26_1_mp2026_01_additions_critical_0', 'm26_1_mp2026_01_additions_exterior', 'm26_1_mp2026_01_additions_exterior_cctv',
        },
        look = 'barriers_up',
        looks = {
            barriers_up = Make.parts('m26_1_mp2026_01_additions_kortz_lowerbarriers_up'),
            barriers_down = Make.parts('m26_1_mp2026_01_additions_kortz_lowerbarriers'),
        },
        extras = { maintenance = Make.parts('m26_1_mp2026_01_additions_exterior_maintenance') },
    },
    kortz_exhibition = {
        label = 'Exhibition of the Kortz Center', x = 2603.17, y = 5903.76, z = -50.00, build = BUILD,
        sets = { 'set_background_art', 'set_exhibit_walls' },
        extras = Make.each({
            alarm = 'set_alarm_panel', camera_button = 'set_camera_button', keypads = 'set_keypads_exhibit',
        }, {
            showcases = 'set_exhibit_robbable', banners = 'set_exhibit_dressing', cameras = 'set_cameras_02',
            glass = 'set_glass_pane', televisions = 'set_tvs',
        }),
    },
    kortz_cellar = {
        label = 'Cellar of the Kortz Center', x = 2631.41, y = 5893.86, z = -62.00, build = BUILD,
        look = 'unlocked',
        looks = Make.each({ locked = 'set_station_1', unlocked = 'set_station_2' }),
        extras = Make.each({ computer = 'set_code_computer', laser_switches = 'set_lazer_switches' }, {
            lockers = 'set_lock_box', keypads = 'set_keypads_basement', cameras = 'set_cameras_03',
        }),
    },
    kortz_loading_bay = {
        label = 'Loading bay of the Kortz Center', x = 2693.67, y = 5877.49, z = -62.00, build = BUILD,
        extras = Make.each({}, { truck = 'set_mule_cargo', keypad = 'set_keypads_loading_bay', cameras = 'set_cameras_04' }),
    },
    kortz_sewers = {
        label = 'Sewers under the Kortz Center', x = 2662.28, y = 5928.21, z = -67.00, build = BUILD,
        extras = (function()
            local gates = {}
            for _, gate in ipairs({
                '01a', '01b', '01c', '02a', '02b', '02c', '03a', '03b', '03c', '03d', '03e', '04b', '04c', '04e',
                '05a', '05c', '05e', '06c', '06d', '06e',
            }) do gates['gate_' .. gate] = 'set_gate_' .. gate end
            return Make.each(gates)
        end)(),
    },
    art_workshop = {
        label = 'Workshop of a mansion', x = 2583.92, y = 5961.41, z = -50.00, build = BUILD,
        extras = Make.each({
            card = 'set_card', drills = 'set_drills', glass_cutter = 'set_glass_cutter', hacking = 'set_hacking', hazmat_suits = 'set_hazmat',
            postal_suits = 'set_mail_suits', military_weapons = 'set_military_weapons', stealth_weapons = 'set_stealth_weapons',
            street_weapons = 'set_street_weapons', tactical_gear = 'set_tactical', thermite = 'set_thermite', tracker = 'set_tracker',
            manhole_key = 'set_manhole', vault_door = 'set_vault_door', usb_stick = 'set_hacking_usb',
        }, { easel_chair = 'set_chair_easel', desk_chair = 'set_chair_desk' }),
        options = {
            assistant = { values = Make.each({ ['1'] = 'set_vault_hacking_og', ['2'] = 'set_vault_hacking_haviland', ['3'] = 'set_vault_hacking_angel' }) },
        },
    },
})
