-- SPDX-License-Identifier: Apache-2.0
-- Bunker, hangar, facility, submarine and arena, in the form of map.lua.
local FACILITY = 'set_int_02_'

--- Three parts of a vehicle that is being built.
local function build_up(name)
    local set = FACILITY .. 'parts_' .. name
    return { values = Make.stages(set .. '1', set .. '2', set .. '3') }
end

local OUTFITS = {}
for _, name in ipairs({
    'paramedic', 'morgue', 'serverfarm', 'iaa', 'steal_avenger', 'foundry', 'riot_van', 'stromberg', 'sub_finale',
    'predator', 'khanjali', 'volatol',
}) do OUTFITS[#OUTFITS + 1] = FACILITY .. 'outfit_' .. name end

local arena = {}
for name, set in pairs({ dystopian = 'dystopian', future = 'scifi', wasteland = 'wasteland' }) do
    for i = 1, 10 do
        arena[('%s_%d'):format(name, i)] = Make.sets(('set_%s_scene'):format(set), ('set_%s_%02d'):format(set, i))
    end
end

Make.places({
    bunker = {
        label = 'Bunker', x = 892.64, y = -3245.87, z = -98.26,
        look = 'plain',
        looks = Make.each({ plain = 'bunker_style_a', blue = 'bunker_style_b', yellow = 'bunker_style_c' }),
        options = {
            equipment = { default = 'basic', values = Make.each({
                basic = { 'standard_bunker_set', 'standard_bunker_set_more' }, better = { 'upgrade_bunker_set', 'upgrade_bunker_set_more' },
            }) },
            security = { default = 'low', values = Make.each({ low = 'standard_security_set', high = 'security_upgrade' }) },
            office = { default = 'open', values = Make.each({ open = 'office_upgrade_set', locked = 'office_blocker_set' }) },
            range = { default = 'open', values = Make.each({ open = 'gun_range_lights', locked = 'gun_range_blocker_set', wall = 'gun_wall_blocker' }) },
        },
        extras = Make.each({ drawings = 'gun_schematic_set' }, { gun_locker = 'gun_locker_upgrade' }),
    },
    bunker_doors = {
        label = 'Closed doors of the bunkers', x = 848.62, y = 2996.57, z = 45.82,
        parts = {
            'gr_case0_bunkerclosed', 'gr_case1_bunkerclosed', 'gr_case2_bunkerclosed', 'gr_case3_bunkerclosed',
            'gr_case4_bunkerclosed', 'gr_case5_bunkerclosed', 'gr_case6_bunkerclosed', 'gr_case7_bunkerclosed',
            'gr_case9_bunkerclosed', 'gr_case10_bunkerclosed', 'gr_case11_bunkerclosed',
        },
    },
    hangar = {
        label = 'Hangar', x = -1267.00, y = -3013.14, z = -49.50,
        sets = { 'set_tint_shell' },
        options = {
            floor = { default = '1', values = Make.numbered('set_floor_%d', 2) },
            floor_marking = { default = '1', values = Make.numbered('set_floor_decal_%d', 9) },
            office = { default = 'basic', values = Make.each({
                basic = 'set_office_basic', modern = 'set_office_modern', traditional = 'set_office_traditional',
            }) },
            bedroom = { default = 'modern', values = Make.each({
                modern = { 'set_bedroom_modern', 'set_bedroom_tint' }, traditional = { 'set_bedroom_traditional', 'set_bedroom_tint' },
            }) },
            blinds = { default = 'open', values = Make.each({ open = 'set_bedroom_blinds_open', closed = 'set_bedroom_blinds_closed' }) },
            light = { default = 'yellow', values = Make.each({
                yellow = 'set_lighting_hangar_a', blue = 'set_lighting_hangar_b', white = 'set_lighting_hangar_c',
            }) },
            wall_light = { default = '1', values = Make.numbered('set_lighting_wall_tint%02d', 9) },
        },
        extras = Make.each({ bedroom_mess = 'set_bedroom_clutter' }, { crane = 'set_crane_tint', workshop = 'set_modarea' }),
        tints = {
            'set_tint_shell', 'set_crane_tint', 'set_modarea', 'set_bedroom_tint',
            'set_floor_decal_1', 'set_floor_decal_2', 'set_floor_decal_3', 'set_floor_decal_4', 'set_floor_decal_5',
            'set_floor_decal_6', 'set_floor_decal_7', 'set_floor_decal_8', 'set_floor_decal_9',
        },
        colors = 9, color = 1,
    },
    facility = {
        label = 'Facility', x = 345.00, y = 4842.00, z = -60.00,
        sets = { 'set_int_02_shell' },
        options = {
            floor_marking = { default = '1', values = Make.numbered('set_int_02_decal_%02d', 9) },
            lounge = { default = '1', values = Make.numbered('set_int_02_lounge%d', 3) },
            bedroom = { default = '1', values = Make.each({
                none = 'set_int_02_no_sleep', ['1'] = 'set_int_02_sleep', ['2'] = 'set_int_02_sleep2', ['3'] = 'set_int_02_sleep3',
            }) },
            security = { default = 'there', values = Make.each({ there = 'set_int_02_security', gone = 'set_int_02_no_security' }) },
            cannon = { default = 'there', values = Make.each({ there = 'set_int_02_cannon', gone = 'set_int_02_no_cannon' }) },
            khanjali = build_up('panther'), riot_truck = build_up('riot'), chernobog = build_up('cheno'),
            thruster = build_up('thruster'), avenger = build_up('avenger'),
            mess = { values = Make.stages('set_int_02_clutter1', 'set_int_02_clutter2', 'set_int_02_clutter3', 'set_int_02_clutter4', 'set_int_02_clutter5') },
        },
        extras = Make.each({
            crew_emblem = 'set_int_02_crewemblem', outfits = OUTFITS,
            eagle = 'set_int_02_trophy1', iaa_trophy = 'set_int_02_trophy_iaa', submarine_trophy = 'set_int_02_trophy_sub',
        }),
        tints = {
            'set_int_02_shell', 'set_int_02_lounge1', 'set_int_02_lounge2', 'set_int_02_lounge3', 'set_int_02_sleep',
            'set_int_02_sleep2', 'set_int_02_sleep3', 'set_int_02_security', 'set_int_02_cannon', 'set_int_02_trophy_sub',
        },
        colors = 9, color = 1,
    },
    facility_doors = {
        label = 'Closed doors of the facilities and of the silo', x = 598.49, y = 5556.85, z = 716.76,
        parts = { 'xm_hatch_closed', 'xm_siloentranceclosed_x17', 'xm_bunkerentrance_door', 'xm_hatches_terrain', 'xm_hatches_terrain_lod' },
    },
    submarine = {
        label = 'Kosatka', x = 1560.00, y = 400.00, z = -50.00, build = 2189,
        look = 'workshop',
        looks = Make.each({ workshop = 'entity_set_weapons', brig = 'entity_set_brig' }),
        options = {
            hatch_light = { default = 'on', values = Make.each({ on = 'entity_set_hatch_lights_on', off = 'entity_set_hatch_lights_off' }) },
        },
        extras = Make.each({
            bomb = 'entity_set_demolition', torch = 'entity_set_acetylene', cutter = 'entity_set_plasma',
            fingerprint_copier = 'entity_set_fingerprint', silencers = 'entity_set_suppressors', jammer = 'entity_set_jammer',
        }, { chairs = 'entity_set_guide' }),
    },
    zancudo_lab = {
        label = 'Lab under Fort Zancudo', x = -1916.12, y = 3749.72, z = -100.00, build = 2944,
        extras = Make.each({
            levers = 'entity_set_levers', crates = 'entity_set_crates', weapons = 'entity_set_weapons', lift_lights = 'entity_set_lift_lights',
        }),
    },
    arena = {
        label = 'Arena of the Arena War', x = 2800.00, y = -3800.00, z = 104.10,
        parts = { 'xs_arena_interior' },
        look = 'dystopian_1', looks = arena,
        options = {
            crowd = { default = '4', values = Make.stages('set_crowd_a', 'set_crowd_b', 'set_crowd_c', 'set_crowd_d') },
            light = { default = 'evening', values = Make.each({
                atlantis = 'set_lights_atlantis', evening = 'set_lights_evening', hell = 'set_lights_hell', midday = 'set_lights_midday',
                morning = 'set_lights_morning', night = 'set_lights_night', candy = 'set_lights_saccharine', sandstorm = 'set_lights_sandstorm',
                future_night = 'set_lights_sfnight', storm = 'set_lights_storm', toxic = 'set_lights_toxic',
            }) },
        },
        off = true,
    },
    arena_box = {
        label = 'VIP box of the arena', x = 2799.53, y = -3930.54, z = 182.24,
        parts = { 'xs_arena_interior_vip' }, off = true,
    },
    arena_workshop = {
        label = 'Workshop of the arena', x = 205.00, y = 5180.00, z = -90.00,
        parts = { 'xs_arena_interior_mod' },
        sets = { 'set_int_mod_shell_def' },
        options = {
            style = { default = '1', values = Make.numbered('set_mod1_style_%02d', 9) },
            office = { default = 'standard', values = Make.each({
                standard = 'set_office_standard', industrial = 'set_office_industrial', modern = 'set_office_hitech',
            }) },
        },
        extras = Make.each({ mess = 'set_bench_clutter', christmas = 'set_xmas_decorations' }),
    },
})
