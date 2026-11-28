function scr_loot_weaponstand()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    var predicat = scr_loot_allweapon();
    
    with (o_player)
        lvl = scr_atr("LVL") + random_range(2, 4);
    
    switch (tier)
    {
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
            if (scr_chance_value(100))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + 1, max_lvl + 1, scr_loot_weapon()));
            
            break;
        
        case 6:
        case 7:
        case 8:
        case 9:
        case 10:
            if (scr_chance_value(100))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + 1, max_lvl + 1, scr_loot_weapon()));
            
            break;
        
        case 11:
        case 12:
        case 13:
        case 14:
        case 15:
            if (scr_chance_value(100))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + 2, max_lvl + 2, scr_loot_weapon()));
            
            break;
        
        default:
            if (scr_chance_value(100))
                scr_inventory_add_weapon(scr_find_weapon_params(2, 6, scr_loot_weapon()));
            
            break;
    }
}
