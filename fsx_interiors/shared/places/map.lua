-- SPDX-License-Identifier: Apache-2.0
-- The buildings and pieces of the map of the base game. The form of a place:
--   label    its name
--   x, y, z  where it is
--   build    the game build that brought it. Not there: in every build
--   parts    map parts to load
--   without  map parts that must not be there
--   rooms    points for the furniture: one in each room, and only in the bounds
--            of that room. Without it: x, y, z
--   sets     furniture that is always there
--   looks    { name = { parts, sets } }: one of them is shown
--   look     the look when nobody chooses one
--   options  { name = { values = { name = { parts, sets } }, default } }: one
--            value of each, or none when there is no default
--   extras   { name = { parts, sets, without, on } }: each one on or off.
--            `without` is what an extra takes away. `on`: there unless
--            somebody takes it away
--   tints    furniture that takes a colour, from 0 to `colors`
--   color    the colour when nobody chooses one
--   off      not loaded unless config.lua or a script asks for it
Make.places({
    -- City
    car_dealership = {
        label = 'Premium Deluxe Motorsport', x = -46.00, y = -1097.00, z = 26.42,
        parts = { 'shr_int' },
        look = 'normal',
        looks = {
            normal = { sets = { 'csr_beforeMission' } },
            no_window = { sets = { 'csr_inMission' } },
            wrecked = { sets = { 'csr_afterMissionA' } },
            boarded_up = { sets = { 'csr_afterMissionB' } },
        },
        sets = { 'shutter_open' },
        extras = { shutter_down = { sets = { 'shutter_closed' }, without = { 'shutter_open' } } },
    },
    hospital = {
        label = 'Pillbox Hill Medical Center', x = 298.17, y = -586.31, z = 43.26,
        look = 'normal',
        looks = {
            normal = { parts = { 'rc12b_default' } },
            damaged = { parts = { 'rc12b_destroyed' } },
            repaired = { parts = { 'rc12b_fixed' } },
        },
        -- the wards after the raid. The doors to the street stay shut
        extras = { inside = { parts = { 'rc12b_hospitalinterior', 'rc12b_hospitalinterior_lod' } } },
    },
    morgue = {
        label = 'Morgue', x = 275.40, y = -1361.00, z = 24.50,
        parts = { 'Coroner_Int_on', 'coronertrash' },
    },
    jewel_store = {
        label = 'Vangelico', x = -630.40, y = -236.70, z = 38.06,
        parts = { 'post_hiest_unload' },
    },
    max_renda = {
        label = 'Max Renda', x = -585.82, y = -282.72, z = 35.45,
        parts = { 'refit_unload' },
    },
    union_depository = {
        label = 'Union Depository vault', x = 2.69, y = -667.02, z = 16.13,
        parts = { 'FINBANK' },
    },
    fib_lobby = {
        label = 'FIB lobby', x = 110.40, y = -744.20, z = 45.75,
        parts = { 'FIBlobby' },
    },
    fib_roof = {
        label = 'FIB top floor', x = 134.60, y = -749.00, z = 258.20,
        parts = { 'atriumglmission' },
    },
    fib_fountain = {
        label = 'Fountain at the FIB', x = 174.18, y = -667.90, z = 43.14,
        parts = { 'DT1_05_HC_REMOVE' }, without = { 'DT1_05_HC_REQ', 'dt1_05_hc_end' },
    },
    life_invader = {
        label = 'Lifeinvader lobby', x = -1047.90, y = -233.00, z = 39.00,
        parts = { 'facelobby' },
    },
    lester_factory = {
        label = 'Darnell Bros. factory', x = 716.84, y = -962.05, z = 30.40,
        parts = { 'id2_14_during_door', 'id2_14_during1' },
        extras = {
            blueprint = { sets = { 'V_53_Agency_Blueprint' } },
            bag = { sets = { 'V_35_KitBag' } },
            fire_helmets = { sets = { 'V_35_Fireman' } },
            body_armour = { sets = { 'V_35_Body_Armour' } },
            gas_masks = { sets = { 'Jewel_Gasmasks' } },
            overalls = { sets = { 'v_53_agency _overalls' } }, -- the space is part of the name
        },
    },
    bahama_mamas = {
        label = 'Bahama Mamas West', x = -1388.00, y = -618.42, z = 30.82,
        parts = { 'hei_sm_16_interior_v_bahama_milo_' },
    },
    strip_club = {
        label = 'Vanilla Unicorn', x = 116.10, y = -1291.40, z = 28.26,
        extras = { messy_office = { sets = { 'V_19_Trevor_Mess' } } },
    },
    gun_shops = {
        label = 'Ammu-Nation: hooks on the walls', x = 249.80, y = -47.10, z = 70.00,
        rooms = {
            { 249.8, -47.1, 70.0 }, { 844.0, -1031.5, 28.2 }, { -664.0, -939.2, 21.8 }, { -1308.7, -391.5, 36.7 },
            { -3170.0, 1085.0, 20.8 }, { -1116.0, 2694.1, 18.6 }, { 1695.2, 3756.0, 34.7 }, { -328.7, 6079.0, 31.5 },
            { 2569.8, 297.8, 108.7 },
        },
        sets = { 'GunStoreHooks' },
    },
    gun_clubs = {
        label = 'Ammu-Nation with a shooting range: hooks on the walls', x = 19.10, y = -1110.00, z = 29.80,
        rooms = { { 19.1, -1110.0, 29.8 }, { 811.0, -2152.0, 29.6 } },
        sets = { 'GunClubWallHooks' },
    },
    fame_or_shame = {
        label = 'Maze Bank Arena', x = -248.49, y = -2010.51, z = 30.15,
        parts = { 'sp1_10_real_interior', 'sp1_10_real_interior_lod' },
    },
    car_wash = {
        label = 'Car wash on Innocence Boulevard', x = 26.60, y = -1392.00, z = 29.36,
        look = 'open',
        looks = {
            open = { parts = { 'Carwash_with_spinners' } },
            no_brushes = { parts = { 'Carwash_without_spinners' } },
        },
    },
    garage_la_mesa = {
        label = 'Garage door in La Mesa', x = 970.27, y = -1826.57, z = 31.11,
        parts = { 'bkr_bi_id1_23_door' },
    },
    lost_clubhouse = {
        label = 'Clubhouse of The Lost', x = 984.16, y = -95.37, z = 74.50,
        parts = { 'bkr_bi_hw1_13_int' },
    },
    tunnel = {
        label = 'Tunnel under the city', x = -49.42, y = -558.88, z = 30.05,
        parts = { 'v_tunnel_hole', 'v_tunnel_hole_lod' },
    },
    billboards = {
        label = 'Billboards', x = -580.00, y = -330.00, z = 35.00,
        parts = { 'FruitBB', 'sc1_01_newbill', 'hw1_02_newbill', 'hw1_emissive_newbill', 'sc1_14_newbill', 'dt1_17_newbill' },
    },
    construction_lift = {
        label = 'Lift of the construction site', x = -180.58, y = -1016.93, z = 28.29,
        parts = { 'dt1_21_prop_lift_on' },
    },
    dock_cranes = {
        label = 'Cranes at the docks', x = 887.73, y = -2922.29, z = 34.00,
        parts = { 'dockcrane1', 'pcranecont' },
    },
    cargo_ship = {
        label = 'Cargo ship at the docks', x = -168.18, y = -2364.83, z = 20.00,
        look = 'afloat',
        looks = {
            afloat = { parts = { 'cargoship', 'ship_occ_grp1' } },
            sunk = { parts = { 'sunkcargoship', 'ship_occ_grp2' } },
        },
    },
    ferris_wheel = {
        label = 'Ferris wheel on the pier', x = -1645.55, y = -1113.04, z = 12.65,
        parts = { 'ferris_finale_anim' },
    },
    red_carpet = {
        label = 'Red carpet at the Oriental Theater', x = 300.59, y = 199.76, z = 104.38,
        parts = { 'redCarpet' }, off = true,
    },

    -- Outside the city
    banham_house = {
        label = 'House in Banham Canyon', x = -3086.43, y = 339.25, z = 6.37,
        look = 'open',
        looks = {
            open = { parts = { 'ch1_02_open' } },
            closed = { parts = { 'ch1_02_closed' } },
        },
    },
    josh_house = {
        label = 'House of Josh Bernstein', x = -1117.16, y = 303.09, z = 66.52,
        look = 'normal',
        looks = {
            normal = { parts = { 'bh1_47_joshhse_unburnt', 'bh1_47_joshhse_unburnt_lod' } },
            burnt = { parts = { 'bh1_47_joshhse_burnt', 'bh1_47_joshhse_burnt_lod' } },
        },
    },
    cluckin_bell = {
        label = 'Cluckin\' Bell factory in Paleto Bay', x = -146.38, y = 6161.50, z = 30.21,
        parts = { 'CS1_02_cf_onmission1', 'CS1_02_cf_onmission2', 'CS1_02_cf_onmission3', 'CS1_02_cf_onmission4' },
        without = { 'CS1_02_cf_offmission' },
    },
    farm = {
        label = 'O\'Neil farm in Grapeseed', x = 2447.90, y = 4973.40, z = 47.70,
        look = 'normal',
        looks = {
            normal = { parts = { 'farm', 'farmint', 'farm_lod', 'farm_props', 'des_farmhouse' } },
            burnt = { parts = { 'farm_burnt', 'farm_burnt_lod', 'farm_burnt_props', 'farmint_cap' } },
        },
    },
    trailer_park = {
        label = 'Trailer at Stab City', x = 49.49, y = 3744.47, z = 43.78,
        parts = { 'methtrailer_grp1' },
    },
    church_grave = {
        label = 'Grave at the Hill Valley Church', x = -282.46, y = 2835.85, z = 54.89,
        look = 'closed',
        looks = {
            closed = { parts = { 'lr_cs6_08_grave_closed' } },
            open = { parts = { 'lr_cs6_08_grave_open' } },
        },
    },
    quartz_trains = {
        label = 'Trains at the quarry', x = 2773.61, y = 2835.33, z = 35.19,
        parts = { 'cs5_4_trains' },
    },
    railway = {
        label = 'Railway tracks', x = 2626.37, y = 2949.87, z = 39.14,
        parts = { 'ld_rail_01_track', 'ld_rail_02_track' },
    },
    raton_canyon = {
        label = 'River in Raton Canyon', x = -1652.83, y = 4445.28, z = 2.52,
        look = 'shallow',
        looks = {
            shallow = { parts = { 'CanyonRvrShallow' } },
            deep = { parts = { 'CanyonRvrDeep' } },
        },
    },
    zancudo_river = {
        label = 'Zancudo River', x = 86.82, y = 3191.65, z = 30.46,
        parts = { 'cs3_05_water_grp1', 'cs3_05_water_grp1_lod', 'trv1_trail_start' },
    },
    cassidy_creek = {
        label = 'Cassidy Creek', x = -421.68, y = 4419.39, z = 31.39,
        parts = { 'canyonriver01', 'canyonriver01_lod' },
    },
    graffiti = {
        label = 'Graffiti on billboards', x = 1861.28, y = 2402.11, z = 54.45,
        parts = { 'ch3_rd2_bishopschickengraffiti', 'cs5_04_mazebillboardgraffiti', 'cs5_roads_ronoilgraffiti' },
    },
    zancudo_gates = {
        label = 'Closed gates at Fort Zancudo', x = -1600.30, y = 2806.73, z = 17.20,
        parts = { 'CS3_07_MPGates' }, off = true,
    },
    ufo_hippies = {
        label = 'UFO over the hippie camp', x = 2490.48, y = 3774.84, z = 2414.04,
        parts = { 'ufo' }, off = true,
    },
    ufo_chiliad = {
        label = 'UFO over Mount Chiliad', x = 501.53, y = 5593.87, z = 796.23,
        parts = { 'ufo_eye' }, off = true,
    },
    ufo_zancudo = {
        label = 'UFO over Fort Zancudo', x = -2052.00, y = 3237.06, z = 1456.97,
        parts = { 'ufo_lod' }, off = true,
    },
})
