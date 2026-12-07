function scr_loot_dungeonbookshelf()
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
                var result = scr_linear_chance(60, 35, 3, 1, 1);
                
                if (result == 1)
                    scr_inventory_add_item(choose(5252, 5257, 5084, 5177, 5083, 5086, 5053, 5047));
                else if (result == 2)
                    scr_inventory_add_item(choose(5225, 5224, 5222));
                else if (result == 3)
                    scr_inventory_add_item(choose(4822, 4826, 7461, 4866, 4849, 4859, 4831, 4836, 4845, 4862, 4853, 4879, 3059, 4870, 4884, 4891, 4897, 4900, 7599));
                else if (result == 4)
                    scr_inventory_add_item(choose(1413, 426, 311, 1317, 8152, 8343, 2938, 4339, 1367, 3326, 1725));
                
                break;
            
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                var result = scr_linear_chance(50, 30, 1, 3, 1, 2, 2);
                
                if (result == 1)
                    scr_inventory_add_item(choose(5055, 5252, 5257, 5084, 5177, 5083, 5086, 5053, 5057, 5056, 5047, 5071));
                else if (result == 2)
                    scr_inventory_add_item(choose(5187));
                else if (result == 3)
                    scr_inventory_add_item(choose(5225, 5224, 5222));
                else if (result == 4)
                    scr_inventory_add_item(choose(4822, 4826, 7461, 4866, 4849, 4859, 4831, 4836, 4845, 4862, 4853, 4879, 3059, 4870, 4884, 4891, 4897, 4900, 7599));
                else if (result == 5)
                    scr_inventory_add_item(choose(4823, 4827, 4102, 4867, 4850, 4860, 4832, 4837, 4846, 4863, 4854, 4880, 2102, 4872, 4889, 4894, 4898, 4901, 5355));
                else if (result == 6)
                    scr_inventory_add_item(choose(1413, 426, 311, 1317, 8152, 8343, 2938, 4339, 1367, 3326, 1725));
                
                break;
            
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
                var result = scr_linear_chance(50, 40, 2, 2, 1, 1, 1, 1, 2);
                
                if (result == 1)
                    scr_inventory_add_item(choose(5055, 5252, 5257, 5084, 5177, 5083, 5086, 5066, 5053, 5057, 5056, 5060, 5047, 5048, 5050, 175));
                else if (result == 2)
                    scr_inventory_add_item(choose(5187));
                else if (result == 3)
                    scr_inventory_add_item(choose(5225, 5224, 5222));
                else if (result == 4)
                    scr_inventory_add_item(choose(4822, 4826, 7461, 4866, 4849, 4859, 4831, 4836, 4845, 4862, 4853, 4879, 3059, 4870, 4884, 4891, 4897, 4900, 7599));
                else if (result == 5)
                    scr_inventory_add_item(choose(4823, 4827, 4102, 4867, 4850, 4860, 4832, 4837, 4846, 4863, 4854, 4880, 2102, 4872, 4889, 4894, 4898, 4901, 5355));
                else if (result == 6)
                    scr_inventory_add_item(choose(4824, 4829, 6292, 4869, 4851, 4861, 4833, 4844, 4848, 4864, 4857, 4881, 2777, 4876, 4890, 4895, 4899, 4902, 506));
                else if (result == 7)
                    scr_inventory_add_item(choose(4825, 4830, 3611, 7565, 2601, 4883, 4878, 4890));
                else if (result == 8)
                    scr_inventory_add_item(choose(1413, 426, 311, 1317, 8152, 8343, 2938, 4339, 1367, 3326, 1725));
                
                break;
            
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
                var result = scr_linear_chance(49, 40, 2, 3, 1, 1, 1, 1, 2);
                
                if (result == 1)
                    scr_inventory_add_item(choose(5055, 5252, 5257, 5084, 5177, 5083, 5086, 5066, 5053, 5057, 5056, 5060, 5047, 5048, 5050, 175));
                else if (result == 2)
                    scr_inventory_add_item(choose(5187, 5195));
                else if (result == 3)
                    scr_inventory_add_item(choose(5225, 5224, 5222));
                else if (result == 4)
                    scr_inventory_add_item(choose(4822, 4826, 7461, 4866, 4849, 4859, 4831, 4836, 4845, 4862, 4853, 4879, 3059, 4870, 4884, 4891, 4897, 4900, 7599));
                else if (result == 5)
                    scr_inventory_add_item(choose(4823, 4827, 4102, 4867, 4850, 4860, 4832, 4837, 4846, 4863, 4854, 4880, 2102, 4872, 4889, 4894, 4898, 4901, 5355));
                else if (result == 6)
                    scr_inventory_add_item(choose(4824, 4829, 6292, 4869, 4851, 4861, 4833, 4844, 4848, 4864, 4857, 4881, 2777, 4876, 4890, 4895, 4899, 4902, 506));
                else if (result == 7)
                    scr_inventory_add_item(choose(4825, 4830, 3611, 4883, 4878, 7565, 4890));
                else if (result == 8)
                    scr_inventory_add_item(choose(1413, 426, 311, 1317, 8152, 8343, 2938, 4339, 1367, 3326, 1725));
                
                break;
            
            default:
                var result = scr_linear_chance(60, 32, 1, 3, 1, 1, 2);
                
                if (result == 1)
                    scr_inventory_add_item(choose(5055, 5252, 5257, 5084, 5177, 5083, 5086, 5066, 5053, 5057, 5056, 5060, 5047, 5251));
                else if (result == 2)
                    scr_inventory_add_item(choose(5187, 5177));
                else if (result == 3)
                    scr_inventory_add_item(choose(5225, 5224, 5222));
                else if (result == 4)
                    scr_inventory_add_item(choose(4822, 4826, 7461, 4866, 4849, 4859, 4831, 4836, 4845, 4862, 4853, 4879, 3059, 4870, 4884, 4891, 4897, 4900, 7599));
                else if (result == 5)
                    scr_inventory_add_item(choose(4823, 4827, 4102, 4867, 4850, 4860, 4832, 4837, 4846, 4863, 4854, 4880, 2102, 4872, 4889, 4894, 4898, 4901, 5355));
                else if (result == 6)
                    scr_inventory_add_item(choose(1413, 426, 311, 1317, 8152, 8343, 2938, 4339, 1367, 3326, 1725));
                
                break;
        }
    }
}
