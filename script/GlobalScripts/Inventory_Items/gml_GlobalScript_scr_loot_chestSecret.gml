function scr_loot_chestSecret()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    var predicat = scr_loot_allweapon();
    
    with (o_player)
        lvl = scr_atr("LVL") + random_range(2, 6);
    
    switch (tier)
    {
        case 1:
        case 2:
        case 3:
        case 4:
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(300 + irandom_range(150, 300));
            
            if (scr_chance_value(50))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(5, 7), max_lvl + choose(5, 7, 9), scr_loot_armor()), UnknownEnum.Value_3);
            else
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(5, 7), max_lvl + choose(5, 7, 9), scr_loot_weapon()), UnknownEnum.Value_3);
            
            if (scr_chance_value(66))
                scr_inventory_add_item(choose(5177, 5224, 5187, 5195));
            
            repeat (irandom_range(2, 4))
            {
                if (scr_chance_value(100))
                {
                    var gems = choose(5117, 5123, 5121, 5122, 5124);
                    var precious = choose(5052, 5053, 5055, 5056, 5057, 5068, 5067);
                    var goods = choose(5071, 5048, 5050, 175, 5082);
                    scr_inventory_add_item(choose(gems, precious, goods));
                }
            }
            
            if (scr_chance_value(66))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(2, 4, 6), max_lvl + choose(4, 6, 8), scr_loot_jewel()), UnknownEnum.Value_3);
            
            break;
        
        case 5:
        case 6:
        case 7:
        case 8:
        case 9:
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(500 + irandom_range(252, 500));
            
            if (scr_chance_value(50))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(3, 5), max_lvl + choose(4, 6, 8), scr_loot_armor()), UnknownEnum.Value_3);
            else
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(3, 5), max_lvl + choose(4, 6, 8), scr_loot_weapon()), UnknownEnum.Value_3);
            
            if (scr_chance_value(66))
                scr_inventory_add_item(choose(5177, 5224, 5187, 5195));
            
            repeat (irandom_range(2, 4))
            {
                if (scr_chance_value(100))
                {
                    var gems = choose(5117, 5123, 5121, 5122, 5124, 9358, 5126);
                    var precious = choose(5052, 5053, 5055, 5056, 5057, 5068, 5067, 5061, 5060);
                    var goods = choose(5071, 5048, 5050, 175, 5082);
                    scr_inventory_add_item(choose(gems, precious, goods));
                }
            }
            
            if (scr_chance_value(66))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(2, 4, 6), max_lvl + choose(4, 6, 8), scr_loot_jewel()), UnknownEnum.Value_3);
            
            break;
        
        case 10:
        case 11:
        case 12:
        case 13:
        case 14:
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(750 + irandom_range(375, 750));
            
            if (scr_chance_value(50))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(4, 6), max_lvl + choose(5, 7), scr_loot_armor()), UnknownEnum.Value_3);
            else
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(4, 6), max_lvl + choose(5, 7), scr_loot_weapon()), UnknownEnum.Value_3);
            
            if (scr_chance_value(66))
                scr_inventory_add_item(choose(5177, 5224, 5187, 5195));
            
            repeat (irandom_range(2, 4))
            {
                if (scr_chance_value(100))
                {
                    var gems = choose(5123, 5122, 5124, 9358, 5126, 5128, 5133);
                    var precious = choose(5056, 5057, 5068, 5067, 5076, 5063, 5060);
                    scr_inventory_add_item(choose(gems, precious));
                }
            }
            
            if (scr_chance_value(66))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl, max_lvl + choose(4, 6, 8), scr_loot_jewel()), UnknownEnum.Value_3);
            
            break;
        
        case 15:
        case 16:
        case 17:
        case 18:
        case 19:
        case 20:
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(1000 + irandom_range(500, 1000));
            
            if (scr_chance_value(50))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(3, 5), max_lvl + choose(4, 6, 8), scr_loot_weapon()), UnknownEnum.Value_3);
            else
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(3, 5), max_lvl + choose(4, 6, 8), scr_loot_armor()), UnknownEnum.Value_3);
            
            if (scr_chance_value(66))
                scr_inventory_add_item(choose(5177, 5224, 5187, 5195));
            
            repeat (irandom_range(2, 4))
            {
                if (scr_chance_value(100))
                {
                    var gems = choose(9358, 5126, 5128, 5133, 5131);
                    var precious = choose(5076, 5063, 5060, 5059, 5075, 5072);
                    scr_inventory_add_item(choose(gems, precious));
                }
            }
            
            if (scr_chance_value(66))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl, max_lvl + choose(4, 6, 8), scr_loot_jewel()), UnknownEnum.Value_3);
            
            if (scr_chance_value(66))
            {
                with (scr_inventory_add_weapon(choose("Jarl Blade", "Royal Sword", "Relict Blade", "Guard Broadsword", "Decorated Saber", "Ancient Scimitar", "Gilded Axe", "Feudal Axe", "Decorated Flanged Mace", "Decorated Warhammer", "Ornate Greatsword", "Espadon", "Faceless Spear", "Decorated Voulge", "Exquisite Grandmace", "Relict Polehammer", "Decorated Longbow", "Relic Bow", "Guard Crossbow", "Orient Staff", "Relict Staff", "Hermit Staff", "Guardian Shield", "Sun Shield", "Uroboros Shield", "Engraved Boots", "Decorated Barbute", "Joust Bascinet", "Joust Topfhelm", "Pigfaced Bascinet", "Decorated Sallet", "Mastercrafted Sallet", "Hermit Circlet", "Royal Ranger Gambeson", "Ceremonial Cuirass", "Vagabond Knight Armor", "Druid Robe", "Hermit Ring"), UnknownEnum.Value_6))
                    scr_inv_atr_set("Duration", irandom_range(50, 75));
            }
            
            break;
        
        default:
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(1500 + irandom_range(250, 500));
            
            if (scr_chance_value(50))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(8, 10, 12), max_lvl + choose(8, 10, 12), scr_loot_weapon()), UnknownEnum.Value_3);
            else if (scr_chance_value(100))
                scr_inventory_add_weapon(scr_find_weapon_params(min_lvl + choose(8, 10, 12), max_lvl + choose(8, 10, 12), scr_loot_armor()), UnknownEnum.Value_3);
            
            if (scr_chance_value(100))
                scr_inventory_add_item(choose(5177, 5224, 5187, 5195));
            
            if (scr_chance_value(100))
            {
                var gems = choose(9358, 5126, 5128, 5133, 5131);
                var precious = choose(5076, 5063, 5060, 5059, 5075, 5072);
                scr_inventory_add_item(choose(gems, precious));
            }
            
            if (scr_chance_value(66))
                scr_inventory_add_weapon(choose("Silver Ring", "Bronze Ring With Amethyst", "Silver Ring With Amethyst", "Golden Ring", "Golden Aquamarine Ring", "Golden Patterned Ring", "Golden Fancy Ring", "Golden Saphire Ring", "Golden Ruby Ring", "Ornate Ruby Ring", "Ruby Necklace", "Sapphire Pendant", "Golden Medallion", "Jibean Pendant", "Amber Amulet", "Azure Amulet", "Fang Amulet"));
            
            if (scr_chance_value(66))
            {
                with (scr_inventory_add_weapon(choose("Jarl Blade", "Royal Sword", "Relict Blade", "Guard Broadsword", "Decorated Saber", "Ancient Scimitar", "Gilded Axe", "Feudal Axe", "Decorated Flanged Mace", "Decorated Warhammer", "Ornate Greatsword", "Espadon", "Faceless Spear", "Decorated Voulge", "Exquisite Grandmace", "Relict Polehammer", "Decorated Longbow", "Relic Bow", "Guard Crossbow", "Orient Staff", "Relict Staff", "Hermit Staff", "Guardian Shield", "Sun Shield", "Uroboros Shield", "Engraved Boots", "Decorated Barbute", "Joust Bascinet", "Joust Topfhelm", "Pigfaced Bascinet", "Decorated Sallet", "Mastercrafted Sallet", "Royal Ranger Gambeson", "Ceremonial Cuirass", "Vagabond Knight Armor", "Joust Armor", "Druid Robe", "Hermit Ring"), UnknownEnum.Value_6))
                    scr_inv_atr_set("Duration", irandom_range(50, 75));
            }
            
            break;
    }
    
    scr_random_speech("containerRich");
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_6 = 6
}
