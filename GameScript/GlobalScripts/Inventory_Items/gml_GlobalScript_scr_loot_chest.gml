function lootScriptShowData(arg0)
{
}

function scr_loot_chest()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    var predicat = scr_loot_allweapon();
    
    with (o_player)
        lvl = scr_atr("LVL") + irandom_range(0, 2);
    
    switch (tier)
    {
        case 1:
        case 2:
        case 3:
        case 4:
            if (scr_chance_value(25))
                scr_inventory_add_weapon(scr_find_weapon_params(2, 6, scr_loot_weapon()));
            
            if (scr_chance_value(25))
                scr_inventory_add_weapon(scr_find_weapon_params(2, 6, scr_loot_armor()));
            
            if (scr_chance_value(5))
                scr_inventory_add_item(choose(5177, 5224, 5222));
            
            if (scr_chance_value(5))
                scr_inventory_add_item(choose(4871, 1437, 5717, 1110, 1887, 4657));
            
            scr_inventory_add_item(4776, id, 25 + irandom(50));
            
            if (scr_chance_value(35))
            {
                var gems = choose(5119, 5117);
                var precious = choose(5052, 5053, 5055, 5068);
                var goods = choose(5084, 5082, 5058, 5110, 5099, 5096, 5100, 5106, 5080, 5091, 5085);
                scr_inventory_add_item(choose(gems, precious, goods));
            }
            else
            {
                scr_inventory_add_item(choose(5213, 5214, 5209, 5186, 5190, 5185, 5178, 5191, 5217));
            }
            
            if (scr_chance_value(7.5))
                scr_inventory_add_weapon(choose("Silver Ring", "Bronze Ring With Amethyst", "Silver Ring With Amethyst", "Silver Ring With Topaz", "Amber Amulet"));
            
            if (scr_chance_value(0.5))
            {
                var category1 = choose(5129, 5133);
                scr_inventory_add_item(category1);
            }
            
            break;
        
        case 5:
        case 6:
        case 7:
        case 8:
        case 9:
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(2, 10, scr_loot_weapon()));
            
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(2, 10, scr_loot_armor()));
            
            if (scr_chance_value(7.5))
                scr_inventory_add_item(choose(5177, 5224, 5222));
            
            if (scr_chance_value(10))
                scr_inventory_add_item(choose(4871, 1437, 5717, 1110, 1887, 4657));
            
            scr_inventory_add_item(4776, id, 50 + irandom(100));
            
            if (scr_chance_value(40))
            {
                var gems = choose(5119, 5117, 5123, 5121, 5122, 5124, 5123);
                var precious = choose(5052, 5053, 5055, 5056, 5057, 5068, 5067, 5063);
                var goods = choose(5084, 5082, 5083, 5048, 5050, 175, 5058, 5110, 5099, 5111, 5096, 5100, 5106, 5080, 5091, 5085);
                scr_inventory_add_item(choose(gems, precious, goods));
            }
            else
            {
                scr_inventory_add_item(choose(5213, 5214, 5209, 5186, 5190, 5185, 5178, 5191, 5217));
            }
            
            if (scr_chance_value(7.5))
                scr_inventory_add_weapon(choose("Silver Ring", "Bronze Ring With Amethyst", "Silver Ring With Amethyst", "Silver Ring With Topaz", "Silver Ring With Aquamarine", "Golden Ring", "Golden Patterned Ring", "Golden Fancy Ring", "Amber Amulet", "Golden Medallion"));
            
            if (scr_chance_value(1))
            {
                var category1 = choose(5129, 5133);
                scr_inventory_add_item(category1);
            }
            
            break;
        
        case 10:
        case 11:
        case 12:
        case 13:
        case 14:
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(6, 14, scr_loot_weapon()));
            
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(6, 14, scr_loot_armor()));
            
            if (scr_chance_value(10))
                scr_inventory_add_item(choose(5177, 5224, 5222));
            
            if (scr_chance_value(10))
                scr_inventory_add_item(choose(4871, 1437, 3861, 5717, 1110, 6334, 1887, 4657, 2561));
            
            scr_inventory_add_item(4776, id, 100 + irandom(200));
            
            if (scr_chance_value(60))
            {
                var gems = choose(5119, 5117, 5123, 5121, 5122, 5124, 5123, 5126);
                var precious = choose(5052, 5053, 5055, 5056, 5057, 5068, 5067, 5064, 5063, 5066, 5061);
                var goods = choose(5084, 5082, 5083, 5048, 5050, 175, 5058, 5110, 5099, 5111, 5096, 5100, 5106, 5080, 5091, 5085);
                var elven = choose(5071, 5072, 5076, 5072, 4974, 4973, 4970, 5215);
                scr_inventory_add_item(choose(gems, precious, goods, elven));
            }
            else
            {
                scr_inventory_add_item(choose(5213, 5214, 5209, 5186, 5190, 5185, 5178, 5191, 5217));
            }
            
            if (scr_chance_value(7.5))
                scr_inventory_add_weapon(choose("Silver Ring", "Bronze Ring With Amethyst", "Silver Ring With Amethyst", "Silver Ring With Topaz", "Golden Ring", "Golden Patterned Ring", "Golden Fancy Ring", "Silver Ring With Aquamarine", "Amber Amulet", "Golden Medallion"));
            
            if (scr_chance_value(1.5))
            {
                var category1 = choose(5129, 5133, 5128);
                scr_inventory_add_item(category1);
            }
            
            break;
        
        case 15:
        case 16:
        case 17:
        case 18:
        case 19:
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(8, 20, scr_loot_weapon()));
            
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(8, 20, scr_loot_armor()));
            
            if (scr_chance_value(15))
                scr_inventory_add_item(choose(5177, 5224, 5222));
            
            if (scr_chance_value(10))
                scr_inventory_add_item(choose(4871, 1437, 3861, 5838, 5717, 1110, 6334, 53, 1887, 4657, 2561, 2604, 3666));
            
            scr_inventory_add_item(4776, id, 150 + irandom(300));
            
            if (scr_chance_value(80))
            {
                var gems = choose(5119, 5117, 5123, 5121, 5122, 5124, 5123, 5126, 5128, 5133, 5129, 5131);
                var precious = choose(5052, 5053, 5055, 5056, 5057, 5068, 5067, 5064, 5063, 5066, 5061, 5060, 5059);
                var goods = choose(5084, 5082, 5083, 5048, 5050, 175, 5058, 5110, 5099, 5111, 5096, 5100, 5106, 5080, 5091, 5085);
                var elven = choose(5071, 5070, 5072, 5076, 5075, 5073, 5072, 4974, 4973, 4970, 5215);
                scr_inventory_add_item(choose(gems, precious, goods, elven));
            }
            else
            {
                scr_inventory_add_item(choose(5213, 5214, 5209, 5186, 5190, 5185, 5178, 5191, 5217));
            }
            
            if (scr_chance_value(7.5))
                scr_inventory_add_weapon(choose("Silver Ring", "Bronze Ring With Amethyst", "Silver Ring With Amethyst", "Silver Ring With Topaz", "Golden Ring", "Golden Patterned Ring", "Golden Fancy Ring", "Silver Ring With Aquamarine", "Silver Ruby Ring", "Golden Saphire Ring", "Amber Amulet", "Golden Medallion"));
            
            if (scr_chance_value(2))
            {
                var category1 = choose(5129, 5133, 5128);
                scr_inventory_add_item(category1);
            }
            
            break;
        
        default:
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(1, lvl + 5, scr_loot_weapon()));
            
            if (scr_chance_value(20))
                scr_inventory_add_weapon(scr_find_weapon_params(1, lvl + 5, scr_loot_armor()));
            
            if (scr_chance_value(7.5))
                scr_inventory_add_item(choose(5177, 5224, 5222));
            
            if (scr_chance_value(10))
                scr_inventory_add_item(choose(4871, 1437, 5717, 1110, 1887, 4657));
            
            scr_inventory_add_item(4776, id, 25 + irandom(50));
            
            if (scr_chance_value(75))
            {
                var gems = choose(5119, 5117, 5123, 5121, 5122, 5124, 5123);
                var precious = choose(5052, 5053, 5055, 5056, 5057, 5068, 5067, 5064, 5063);
                var goods = choose(5084, 5082, 5083, 5048, 5050, 175, 5058, 5110, 5099, 5111, 5096, 5100, 5106, 5080, 5091, 5085);
                var elven = choose(5071, 4974, 4973, 4970, 5215);
                scr_inventory_add_item(choose(gems, precious, goods, elven));
            }
            else
            {
                scr_inventory_add_item(choose(5213, 5214, 5209, 5186, 5190, 5185, 5178, 5191, 5217));
            }
            
            if (scr_chance_value(10))
                scr_inventory_add_weapon(choose("Silver Ring", "Bronze Ring With Amethyst", "Silver Ring With Amethyst", "Silver Ring With Topaz", "Golden Ring", "Golden Patterned Ring", "Golden Fancy Ring", "Amber Amulet", "Golden Medallion"));
            
            break;
    }
}
