-- SPDX-License-Identifier: Apache-2.0
-- The flats, houses and penthouses that players own in GTA Online, in the
-- form of map.lua.
local HIGH = 'apart_hi'

--- What is left lying about, more with each number.
local function mess(kind, smoke)
    local function stages(what) return { values = Make.stages(kind .. what .. '_a', kind .. what .. '_b', kind .. what .. '_c') } end
    return { drinks = stages('_booze'), smoke = stages(smoke or '_smokes'), clothes = stages('_strip') }
end

--- `room` is a point for the furniture. Needed where x, y, z is also in the
--- bounds of the flat above or below.
local function home(label, x, y, z, parts, room)
    return { label = label, x = x, y = y, z = z, parts = parts, options = mess(HIGH), rooms = room and { room } }
end

Make.places({
    flat_low = {
        label = 'Low-end flat', x = 261.46, y = -998.82, z = -99.01,
        options = mess('studio_lo', '_smoke'),
    },
    flat_mid = {
        label = 'Mid-range flat', x = 347.27, y = -999.30, z = -99.20,
        options = mess('apart_mid', '_smoke'),
    },

    -- High-end flats
    integrity_way_28 = home('4 Integrity Way, flat 28', -31.35, -594.57, 80.03),
    integrity_way_30 = home('4 Integrity Way, flat 30', -17.72, -588.89, 90.11, nil, { -23.72, -582.89, 90.11 }),
    del_perro_4 = home('Del Perro Heights, flat 4', -1452.29, -540.29, 74.04),
    del_perro_7 = home('Del Perro Heights, flat 7', -1451.35, -523.83, 56.93, nil, { -1451.35, -523.83, 54.93 }),
    richard_majestic_2 = home('Richard Majestic, flat 2', -912.77, -364.91, 114.27),
    tinsel_towers_42 = home('Tinsel Towers, flat 42', -602.98, 59.07, 98.20),
    eclipse_towers_3 = home('Eclipse Towers, flat 3', -785.17, 323.67, 212.00),

    -- Houses in the hills
    wild_oats_3655 = home('3655 Wild Oats Drive', -174.35, 497.36, 137.65),
    north_conker_2044 = home('2044 North Conker Avenue', 341.51, 437.60, 149.39),
    north_conker_2045 = home('2045 North Conker Avenue', 373.67, 423.41, 145.91),
    hillcrest_2862 = home('2862 Hillcrest Avenue', -682.40, 592.36, 145.39),
    hillcrest_2866 = home('2866 Hillcrest Avenue', -735.30, 588.00, 145.90, { 'apa_stilt_ch2_09c_int' }),
    hillcrest_2868 = home('2868 Hillcrest Avenue', -758.67, 619.03, 144.15),
    hillcrest_2874 = home('2874 Hillcrest Avenue', -859.91, 690.92, 152.86),
    whispymound_3677 = home('3677 Whispymound Drive', 117.33, 559.56, 184.30),
    mad_wayne_2113 = home('2113 Mad Wayne Thunder Drive', -1289.89, 449.53, 97.90),
})

local STYLES = { 'modern', 'moody', 'vibrant', 'sharp', 'monochrome', 'seductive', 'regal', 'aqua' }

--- One of the three penthouses in Eclipse Towers: each style is a map part.
local function penthouse(n, letter, x, y, z, room)
    local looks = {}
    for i, style in ipairs(STYLES) do looks[style] = Make.parts(('apa_v_mp_h_%02d_%s'):format(i, letter)) end
    return {
        label = 'Eclipse Towers, penthouse suite ' .. n, x = x, y = y, z = z, rooms = { room },
        look = 'modern', looks = looks, options = mess(HIGH),
    }
end

Make.places({
    eclipse_penthouse_1 = penthouse(1, 'a', -786.87, 315.76, 217.64, { -788.87, 315.76, 218.64 }),
    eclipse_penthouse_2 = penthouse(2, 'b', -774.02, 342.04, 196.69, { -772.02, 339.04, 194.69 }),
    eclipse_penthouse_3 = penthouse(3, 'c', -786.96, 315.62, 187.91, { -789.96, 317.62, 185.91 }),
    casino_penthouse = {
        label = 'Penthouse of the Diamond Casino', x = 976.64, y = 70.29, z = 115.16, build = 2060,
        parts = { 'vw_casino_penthouse' },
        sets = { 'Set_Pent_Tint_Shell' },
        options = {
            pattern = { default = '1', values = Make.numbered('Set_Pent_Pattern_%02d', 9) },
            spa = { default = 'open', values = Make.each({ open = 'Set_Pent_Spa_Bar_Open', closed = 'Set_Pent_Spa_Bar_Closed' }) },
            media_room = { default = 'open', values = Make.each({ open = 'Set_Pent_Media_Bar_Open', closed = 'Set_Pent_Media_Bar_Closed' }) },
            card_table = { default = 'there', values = Make.each({ there = 'Set_Pent_Dealer', gone = 'Set_Pent_NoDealer' }) },
            arcade = { values = Make.each({ retro = 'Set_Pent_Arcade_Retro', modern = 'Set_Pent_Arcade_Modern' }) },
            bar_light = { values = Make.each({ ['1'] = 'set_pent_bar_light_0', ['2'] = 'set_pent_bar_light_01', ['3'] = 'set_pent_bar_light_02' }) },
            party = { values = Make.each({
                ['1'] = 'set_pent_bar_party_0', ['2'] = 'set_pent_bar_party_1', ['3'] = 'set_pent_bar_party_2',
                over = 'set_pent_bar_party_after',
            }) },
            mess = { values = Make.stages('Set_Pent_Clutter_01', 'Set_Pent_Clutter_02', 'Set_Pent_Clutter_03') },
        },
        extras = Make.each({
            bar_mess = 'Set_Pent_Bar_Clutter',
            no_guest_room = 'Set_Pent_GUEST_BLOCKER', no_lounge = 'Set_Pent_LOUNGE_BLOCKER',
            no_office = 'Set_Pent_OFFICE_BLOCKER', no_cinema = 'Set_Pent_CINE_BLOCKER',
            no_spa = 'Set_Pent_SPA_BLOCKER', no_bar = 'Set_Pent_BAR_BLOCKER',
        }),
        tints = {
            'Set_Pent_Tint_Shell', 'Set_Pent_Pattern_01', 'Set_Pent_Pattern_02', 'Set_Pent_Pattern_03', 'Set_Pent_Pattern_04',
            'Set_Pent_Pattern_05', 'Set_Pent_Pattern_06', 'Set_Pent_Pattern_07', 'Set_Pent_Pattern_08', 'Set_Pent_Pattern_09',
        },
        colors = 3, color = 1,
    },
})
