function scr_loot_dungeonweaponstand()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    
    repeat (1)
    {
        switch (tier)
        {
            case 1:
            case 2:
            case 3:
            case 4:
                if (scr_chance_value(50))
                    scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(4, 6), max_lvl + choose(4, 6), scr_loot_weapon()));
                
                break;
            
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                if (scr_chance_value(50))
                    scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(4, 6, 8), max_lvl + choose(4, 6, 8), scr_loot_weapon()));
                
                break;
            
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
                if (scr_chance_value(50))
                    scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(6, 8), max_lvl + choose(6, 8), scr_loot_weapon()));
                
                break;
            
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
                if (scr_chance_value(50))
                    scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(6, 8, 10), max_lvl + choose(6, 8, 10), scr_loot_weapon()));
                
                break;
            
            default:
                if (scr_chance_value(66))
                    scr_inventory_add_weapon(scr_find_weapon_params(4, 12, scr_loot_weapon()));
                
                break;
        }
    }
}
