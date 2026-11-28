function scr_loot_nightstand01()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    
    repeat (1 + scr_chance_value(25))
    {
        switch (tier)
        {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
                if (scr_chance_value(15))
                    scr_inventory_add_item(4776, id, irandom_range(1, 10));
                
                if (scr_chance_value(20, 1))
                    scr_inventory_add_item(choose(5268, 5183, 5253, 5257, 5255, 5251, 5261, 5256, 5252, 5257, 5265));
                
                if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(5182, 5178, 5186, 5190, 5196, 5209));
                
                if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(4993, 1667, 4924, 4911, 4999, 5006, 6427));
                
                if (scr_chance_value(3, 1))
                    scr_inventory_add_item(choose(5236, 5192, 5231));
                
                if (scr_chance_value(20))
                    scr_inventory_add_weapon(choose("Old Shirt", "Linen Shirt", "Townsman Shirt", "Apprentice Robe", "Town Gloves", "Leather Gloves", "Peasant Shoes", "Sharp Shoes", "Travelling Shoes", "Copper Ring", "Copper Chain", "Crude Talisman", "Peasant Sash"), UnknownEnum.Value_1);
                
                break;
            
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
                if (scr_chance_value(20))
                    scr_inventory_add_item(4776, id, irandom_range(5, 15));
                
                if (scr_chance_value(20, 1))
                    scr_inventory_add_item(choose(5268, 5183, 5253, 5257, 5255, 5251, 5261, 5256, 5252, 5257, 5265));
                
                if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(5182, 5178, 5186, 5190, 5196, 5181, 5209, 5213, 5184));
                
                if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(4993, 1667, 4924, 4911, 4999, 5006, 6427, 4932, 4927, 5008));
                
                if (scr_chance_value(3, 1))
                    scr_inventory_add_item(choose(5236, 5192, 5234, 5231, 5238));
                
                if (scr_chance_value(20))
                    scr_inventory_add_weapon(choose("Old Shirt", "Linen Shirt", "Townsman Shirt", "Leather Vest", "Doublet", "Town Gloves", "Leather Gloves", "Falconeer Gloves", "Tied Gloves", "Peasant Shoes", "Sharp Shoes", "Travelling Shoes", "Riding Boots", "Hide Boots", "Copper Ring", "Copper Chain", "Crude Talisman", "Amber Amulet", "Bow Talisman", "Silver Ring", "Golden Ring", "Peasant Sash", "Waistband"), UnknownEnum.Value_1);
                
                break;
            
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
                if (scr_chance_value(25))
                    scr_inventory_add_item(4776, id, irandom_range(5, 30));
                
                if (scr_chance_value(20, 1))
                    scr_inventory_add_item(choose(5268, 5183, 5253, 5257, 5255, 5251, 5261, 5256, 5252, 5257, 5265));
                
                if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(5182, 5178, 5186, 5190, 5196, 5187, 5197, 5198, 5217, 5213, 5214));
                
                if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(4993, 1667, 4924, 4911, 4999, 5006, 6427, 4932, 4927, 5008));
                
                if (scr_chance_value(3, 1))
                    scr_inventory_add_item(choose(5236, 5192, 5234, 5231, 5238, 5228));
                
                if (scr_chance_value(20))
                    scr_inventory_add_weapon(choose("Old Shirt", "Linen Shirt", "Townsman Shirt", "Leather Vest", "Doublet", "Pourpoint", "Gambeson", "Quilted Coat", "Town Gloves", "Leather Gloves", "Falconeer Gloves", "Tied Gloves", "Splint Vambraces", "Peasant Shoes", "Sharp Shoes", "Travelling Shoes", "Riding Boots", "Hide Boots", "Tanned Boots", "Splinted Boots", "Copper Ring", "Copper Chain", "Crude Talisman", "Amber Amulet", "Bow Talisman", "Silver Ring", "Golden Ring", "Golden Patterned Ring", "Golden Fancy Ring", "Silver Ring With Amethyst", "Silver Ring With Topaz", "Peasant Sash", "Waistband"), UnknownEnum.Value_1);
                
                break;
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
