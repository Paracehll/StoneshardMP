function scr_loot_wardrobe()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    
    repeat (1 + scr_chance_value(15))
    {
        switch (tier)
        {
            case 1:
            case 2:
            case 3:
            case 4:
                if (scr_chance_value(10, 1))
                    scr_inventory_add_item(choose(5268, 5183, 5253, 5257, 5255, 5249, 4871, 1437, 5717, 1110));
                
                if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(5099, 5110, 5096, 5100, 5107, 5106, 5111, 5080, 5091, 9633, 2024, 5684));
                
                if (scr_chance_value(20))
                    scr_inventory_add_weapon(choose("Peasant Cap", "Peasant Hat", "Hide Boots", "Leather Gloves", "Linen Shirt", "Falconeer Gloves", "Tied Gloves", "Blacksmith Gloves", "Riding Boots", "Leather Bracers", "Wanderer Mantle", "Apprentice Robe", "Leather Vest", "Doublet"), UnknownEnum.Value_1);
                
                break;
            
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                if (scr_chance_value(15, 1))
                    scr_inventory_add_item(choose(5268, 5183, 5253, 5257, 5255, 5249, 4871, 1437, 5717, 1110));
                else if (scr_chance_value(7.5, 1))
                    scr_inventory_add_item(choose(5099, 5110, 5096, 5100, 5107, 5106, 5111, 5080, 5091, 9633, 2024, 5684));
                else if (scr_chance_value(25))
                    scr_inventory_add_weapon(choose("Peasant Cap", "Peasant Hat", "Hood", "Old Shirt", "Linen Shirt", "Peasant Sash", "Peasant Shoes", "Sharp Shoes", "Riding Boots", "Travelling Shoes", "Wanderer Mantle", "Apprentice Robe", "Leather Vest", "Doublet"), UnknownEnum.Value_1);
                
                break;
            
            case 10:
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
                if (scr_chance_value(20, 1))
                    scr_inventory_add_item(choose(5268, 5183, 5253, 5257, 5255, 5249, 4871, 1437, 3861, 5838, 5717, 1110, 6334, 53));
                else if (scr_chance_value(15, 1))
                    scr_inventory_add_item(choose(5099, 5110, 5096, 5100, 5107, 5106, 5111, 5082, 5083, 5080, 9633, 2024, 5684, 5091, 5087, 5085));
                else if (scr_chance_value(25))
                    scr_inventory_add_weapon(choose("Padded Leather Vest", "Padded Doublet", "Hide Boots", "Leather Gloves", "Linen Shirt", "Falconeer Gloves", "Tied Gloves", "Blacksmith Gloves", "Riding Boots", "Leather Bracers", "Wanderer Mantle", "Apprentice Robe", "Leather Vest", "Doublet"), UnknownEnum.Value_1);
                
                break;
            
            default:
                if (scr_chance_value(35, 1))
                    scr_inventory_add_item(choose(5268, 5183, 5253, 5257, 5255, 5249, 4871, 1437, 5717, 1110));
                else if (scr_chance_value(5, 1))
                    scr_inventory_add_item(choose(5099, 5110, 5096, 5100, 5107, 5106, 5111, 5080, 5091));
                else if (scr_chance_value(20))
                    scr_inventory_add_weapon(choose("Peasant Cap", "Peasant Hat", "Hide Boots", "Leather Gloves", "Linen Shirt", "Falconeer Gloves", "Tied Gloves", "Blacksmith Gloves", "Riding Boots", "Leather Bracers", "Wanderer Mantle", "Apprentice Robe", "Leather Vest", "Doublet"), UnknownEnum.Value_1);
                
                break;
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
