-- SPDX-License-Identifier: Apache-2.0
-- The three mansions and what is under them, in the form of map.lua.
local BUILD = 3717

local function assistant(pattern)
    return { default = '3', values = Make.numbered(pattern, 3) }
end

local function mansion(label, x, y, z, parts)
    return {
        label = label, x = x, y = y, z = z, build = BUILD, parts = parts,
        look = 'coastal',
        looks = {
            coastal = Make.sets('set_style_cali', 'set_elev_cali', 'set_art_coastal', 'set_trophy_planter', 'set_shelving_planter', 'set_style_cali_tint'),
            loft = Make.sets('set_style_loft', 'set_elev_loft', 'set_art_loft', 'set_loft_trophy_planter', 'set_loft_shelving_planter'),
            regency = Make.sets('set_style_holly', 'set_elev_holly', 'set_art_regency', 'set_reg_shelving_planter', 'set_reg_trophy_planter'),
        },
        options = {
            wallpaper = { default = 'deco', values = Make.each({
                rustic = 'set_wallpaper_rustic', deco = 'set_wallpaper_deco', coastal = 'set_wallpaper_coastal',
                subtle = 'set_wallpaper_subtle', safari = 'set_wallpaper_safari', pop_art = 'set_wallpaper_popart',
            }) },
            decoration = { values = Make.each({
                christmas = 'set_xmas', halloween = 'set_halloween', lunar_new_year = 'set_lunar', birthday = 'set_birthday',
            }) },
            assistant = assistant('set_ai_tablets_%02d'),
        },
        extras = Make.each({ cat = 'set_pet_cat', dog = 'set_pet_dog', film_poster = 'set_michael_poster' }),
        tints = { 'set_style_cali_tint' }, colors = 3, color = 0,
    }
end

local function cellar(label, x, y, z)
    return {
        label = label, x = x, y = y, z = z, build = BUILD,
        look = 'vault_open',
        looks = Make.each({ vault_open = 'set_vault_door_open', vault_closed = 'set_vault_door_closed' }),
        options = {
            decoration = { values = Make.each({
                christmas = 'set_base_xmas', halloween = 'set_base_halloween', lunar_new_year = 'set_base_new_year',
            }) },
            assistant = assistant('set_base_ai_tablets_%02d'),
            money = { values = Make.stages('set_base_vault_00', 'set_base_vault_01', 'set_base_vault_02', 'set_base_vault_03', 'set_base_vault_04') },
        },
        sets = { 'set_elev_std' },
    }
end

Make.places({
    vinewood_mansion = mansion('The Vinewood Residence', 539.70, 749.09, 201.36, {
        'm25_2_ch2_04_mansion_interior_a', 'm25_2_ch2_04_mansion_interior_b', 'm25_2_ch2_04_mansion_interior_c',
        'apa_ch2_04_mansion_shared', 'apa_ch2_04_mansion_private', 'apa_ch2_04_mansion_furniture', 'apa_ch2_04_mansion_firepit',
        'apa_ch2_04_mansion_railings_p', 'apa_ch2_04_mansion_shared_distantlights', 'apa_ch2_04_mansion_shared_lodlights',
        'm25_2_east_mansion_gym', 'm25_2_east_dog_house',
    }),
    richman_mansion = mansion('Richman Villa', -1666.37, 478.93, 128.22, {
        'm25_2_ch1_06e_mansion_interior_a', 'm25_2_ch1_06e_mansion_interior_b', 'm25_2_ch1_06e_mansion_interior_c',
        'hei_ch1_06e_mansion_shared', 'hei_ch1_06f_mansion_shared', 'hei_ch1_06e_mansion_private', 'hei_ch1_06e_mansion_furniture',
        'hei_ch1_06e_mansion_firepit', 'hei_ch1_06e_mansion_railings_p', 'hei_ch1_06e_mansion_shared_distantlights',
        'hei_ch1_06e_mansion_shared_lodlights', 'm25_2_mansion_gym', 'm25_2_dog_house', 'hei_ch1_roads_mansion',
    }),
    tongva_mansion = mansion('The Tongva Estate', -2586.07, 1909.99, 166.38, {
        'm25_2_ch1_09_mansion_interior_a', 'm25_2_ch1_09_mansion_interior_b', 'm25_2_ch1_09_mansion_interior_c',
        'hei_ch1_09_mansion_shared', 'hei_ch1_09_mansion_private', 'hei_ch1_09_mansion_furniture', 'hei_ch1_09_mansion_firepit',
        'hei_ch1_09_mansion_railings_p', 'hei_ch1_09_mansion_shared_distantlights', 'hei_ch1_09_mansion_shared_lodlights',
        'm25_2_tongva_mansion_gym', 'm25_2_tongva_dog_house',
    }),
    vinewood_mansion_cellar = cellar('The Vinewood Residence, cellar', 547.50, 734.14, 190.50),
    richman_mansion_cellar = cellar('Richman Villa, cellar', -1649.63, 480.98, 117.36),
    tongva_mansion_cellar = cellar('The Tongva Estate, cellar', -2587.50, 1893.19, 155.52),
    mansion_props = {
        label = 'What the three mansions share', x = -1060.00, y = 1141.00, z = 159.00, build = BUILD,
        parts = { 'm25_2_mansion_props' },
    },
})
