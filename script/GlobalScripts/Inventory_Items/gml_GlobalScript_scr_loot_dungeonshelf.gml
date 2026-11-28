function scr_loot_dungeonshelf()
{
    repeat (1 + scr_chance_value(25))
    {
        var result = scr_linear_chance(50, 38, 1, 3, 4, 1, 0.5, 2.5);
        
        if (result == 1)
            scr_inventory_add_item(choose(5257, 5252, 5251, 5269, 5084, 5082, 5083, 5234, 5236, 5052, 5232, 5068, 5177, 5253));
        else if (result == 2)
            scr_inventory_add_item(choose(5187));
        else if (result == 3)
            scr_inventory_add_item(choose(5225, 5224, 5222));
        else if (result == 4)
            scr_inventory_add_item(choose(5047, 5053, 5214, 5213, 5217, 5056, 5071, 5060, 5066, 5058));
        else if (result == 5)
            scr_inventory_add_item(choose(4822, 4826, 4866, 4849, 4859, 4831, 4836, 4845, 4862, 4853, 4879, 4870, 4884, 4891, 4897, 4900, 4318));
        else if (result == 6)
            scr_inventory_add_item(choose(4823, 4827, 4867, 4850, 4860, 4832, 4837, 4846, 4863, 4854, 4880, 4872, 4889, 4894, 4898, 4901, 3151));
        else if (result == 7)
            scr_inventory_add_item(choose(4871, 1437, 5717, 1110, 1887, 4657));
    }
}
