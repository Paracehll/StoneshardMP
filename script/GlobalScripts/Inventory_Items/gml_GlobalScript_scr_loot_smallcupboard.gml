function scr_loot_smallcupboard()
{
    repeat (1)
    {
        var result = scr_linear_chance(45, 20, 2, 3, 2, 3, 25);
        
        if (result == 1)
            scr_inventory_add_item(4776, id, irandom_range(1, 20));
        else if (result == 2)
            scr_inventory_add_item(choose(5182, 5186, 5178, 5196, 5190, 5183));
        else if (result == 3)
            scr_inventory_add_item(choose(5006, 5210, 5209, 5218, 4911, 4924, 4932, 4999, 4940, 5028, 5031, 5025, 5201, 5012));
        else if (result == 4)
            scr_inventory_add_item(choose(5236, 5192, 5228, 5226, 5238, 5231, 5234, 1887, 4657));
        else if (result == 5)
            scr_inventory_add_item(choose(5058, 5052, 5251, 5269, 5259, 5086, 5083, 5084, 5082, 5081, 5275, 434, 3666));
        else if (result == 6)
            scr_inventory_add_item(choose(5261, 5258, 5260, 5256, 5257, 5252, 5265, 5183, 5253, 5264, 5268, 1238));
    }
}
