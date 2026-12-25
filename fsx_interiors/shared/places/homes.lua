-- SPDX-License-Identifier: Apache-2.0
-- The homes of the story's characters, in the form of map.lua.
Make.places({
    michael_house = {
        label = 'Michael\'s house', x = -802.31, y = 175.06, z = 72.84,
        look = 'normal',
        looks = {
            normal = { sets = { 'V_Michael_bed_tidy', 'V_Michael_M_items', 'V_Michael_D_items', 'V_Michael_S_items', 'V_Michael_L_Items' } },
            moved_out = { sets = {
                'V_Michael_bed_Messy', 'V_Michael_M_moved', 'V_Michael_D_Moved', 'V_Michael_L_Moved',
                'V_Michael_S_items_swap', 'V_Michael_M_items_swap',
            } },
        },
        extras = {
            film_poster = { sets = { 'Michael_premier' } },
            fame_or_shame_poster = { sets = { 'V_Michael_FameShame' } },
            plane_ticket = { sets = { 'V_Michael_plane_ticket' } },
            spy_glasses = { sets = { 'V_Michael_JewelHeist' } },
            burger_shot = { sets = { 'burgershot_yoga' } },
        },
    },
    michael_garage = {
        label = 'Michael\'s garage', x = -815.20, y = 186.30, z = 72.50,
        extras = { diving_gear = { sets = { 'V_Michael_Scuba' } } },
    },
    franklin_house = {
        label = 'Franklin\'s house in Vinewood Hills', x = 7.12, y = 536.60, z = 176.00,
        look = 'empty',
        looks = {
            empty = {},
            unpacking = { sets = { 'franklin_unpacking' } },
            settled = { sets = { 'franklin_unpacking', 'franklin_settled' } },
            boxes = { sets = { 'showhome_only' } },
        },
        sets = { 'unlocked' },
        extras = {
            glass_door_closed = { sets = { 'locked' }, without = { 'unlocked' } },
            flyer = { sets = { 'progress_flyer' } },
            tuxedo = { sets = { 'progress_tux' } },
            shirt = { sets = { 'progress_tshirt' } },
            bong = { sets = { 'bong_and_wine' } },
        },
    },
    franklin_aunt = {
        label = 'House of Franklin\'s aunt', x = -9.97, y = -1438.54, z = 31.10,
        look = 'normal',
        looks = {
            normal = {},
            franklin = { sets = { 'V_57_FranklinStuff' } },
            franklin_left = { sets = { 'V_57_Franklin_LEFT' } },
        },
        extras = {
            bandana = { sets = { 'V_57_GangBandana' } },
            bag = { sets = { 'V_57_Safari' } },
        },
    },
    floyd_flat = {
        label = 'Floyd\'s flat', x = -1150.70, y = -1520.71, z = 10.63,
        look = 'normal',
        looks = {
            normal = { sets = { 'swap_clean_apt', 'layer_debra_pic', 'layer_whiskey', 'swap_sofa_A' } },
            messy = { sets = {
                'layer_mess_A', 'layer_mess_B', 'layer_mess_C', 'layer_sextoys_a', 'swap_sofa_B',
                'swap_wade_sofa_A', 'layer_wade_shit', 'layer_torture',
            } },
        },
        sets = { 'swap_mrJam_A' },
        extras = {
            mr_raspberry_jam_broken = { sets = { 'swap_mrJam_B' }, without = { 'swap_mrJam_A' } },
        },
    },
    trevor_trailer = {
        label = 'Trevor\'s trailer', x = 1973.00, y = 3818.00, z = 33.40,
        look = 'messy',
        looks = {
            messy = { parts = { 'TrevorsTrailerTrash' } },
            tidy = { parts = { 'trevorstrailertidy' } },
        },
        extras = {
            police_helmet = { sets = { 'V_26_Trevor_Helmet3' } },
            briefcase = { sets = { 'V_24_Trevor_Briefcase3' } },
            michael_suit = { sets = { 'V_26_Michael_Stay3' } },
        },
    },
})
