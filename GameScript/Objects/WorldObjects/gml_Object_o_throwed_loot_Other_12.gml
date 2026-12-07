with (loot_object)
{
    if (object_is_ancestor(object_index, o_loot_dish_with_plate))
    {
        if (plate == 4497)
        {
            scr_guiAnimation(2019, 1, 1, 0);
            scr_simple_particles_create(38, 5);
            scr_bgRenderCreateDecal(2065);
        }
    }
    else
    {
        switch (object_index)
        {
            case o_loot_wine:
                scr_guiAnimation(2020, 1, 1, 0);
                scr_simple_particles_create(39, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_wine_empty:
                scr_guiAnimation(2020, 1, 1, 0);
                scr_simple_particles_create(39, 5);
                break;
            
            case o_loot_wine1:
                scr_guiAnimation(2025, 1, 1, 0);
                scr_simple_particles_create(42, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_wine1_empty:
                scr_guiAnimation(2025, 1, 1, 0);
                scr_simple_particles_create(42, 5);
                break;
            
            case o_loot_wine2:
                scr_guiAnimation(2027, 1, 1, 0);
                scr_simple_particles_create(43, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_wine2_empty:
                scr_guiAnimation(2027, 1, 1, 0);
                scr_simple_particles_create(43, 5);
                break;
            
            case o_loot_mead:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_spirit:
            case o_loot_spirit_empty:
            case o_loot_mead_empty:
            case o_loot_potion01_empty:
            case o_loot_potion02_empty:
            case o_loot_potion03_empty:
            case o_loot_potion04_empty:
            case o_loot_antitoxin_empty:
            case o_loot_gwinell_elixir_empty:
            case o_loot_essence_empty:
            case o_loot_abasa_empty:
            case o_loot_nikkaf_empty:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                break;
            
            case o_loot_brandy_empty:
                scr_guiAnimation(2021, 1, 1, 0);
                scr_simple_particles_create(40, 5);
                break;
            
            case o_loot_brandy:
            case o_loot_brandy_water:
                scr_guiAnimation(2021, 1, 1, 0);
                scr_simple_particles_create(40, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_aqua_vitae:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_essence:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_libessence:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_hourglass:
                scr_guiAnimation(2016, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                scr_simple_particles_create(33, 3);
                break;
            
            case o_loot_porcelain:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 8);
                break;
            
            case o_loot_clay_jug:
            case o_loot_clay_pot:
                scr_guiAnimation(2018, 1, 1, 0);
                scr_simple_particles_create(37, 5);
                break;
            
            case o_loot_clay_plate:
                scr_guiAnimation(2019, 1, 1, 0);
                scr_simple_particles_create(38, 5);
                break;
            
            case o_loot_clay_pot_water:
            case o_loot_clay_jug_water:
            case o_loot_milk_rot:
            case o_loot_milk:
            case o_b_gamekeeper_brew:
                scr_guiAnimation(2018, 1, 1, 0);
                scr_simple_particles_create(37, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_alchemy_kit:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                break;
            
            case o_loot_antitoxin:
            case o_loot_nikkaf:
            case o_loot_spirit_water:
            case o_loot_mead_water:
            case o_loot_potion01_water:
            case o_loot_potion02_water:
            case o_loot_potion03_water:
            case o_loot_potion04_water:
            case o_loot_gwinell_elexir_water:
            case o_loot_paregoric:
            case o_loot_essence_water:
            case o_loot_abasa_water:
            case o_loot_nikkaf_water:
            case o_loot_paregoric_water:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_inhaler:
                scr_guiAnimation(2011, 1, 1, 0);
                scr_simple_particles_create(32, 5);
                scr_bgRenderCreateDecal(2065);
                break;
            
            case o_loot_oil:
                scr_guiAnimation(2020, 1, 1, 0);
                scr_simple_particles_create(39, 5);
                break;
            
            default:
                if (Material == "glass")
                {
                    scr_guiAnimation(2011, 1, 1, 0);
                    scr_simple_particles_create(32, 5);
                    scr_bgRenderCreateDecal(2065);
                }
                else
                {
                    scr_guiAnimation(2018, 1, 1, 0);
                    scr_simple_particles_create(37, 5);
                }
                
                break;
        }
    }
}
