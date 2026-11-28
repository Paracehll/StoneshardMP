function scr_loot_smallcupboardSecret()
{
    repeat (irandom_range(2, 4))
    {
        var result = scr_linear_chance(0, 25, 25, 25, 25);
        
        if (result == 1)
            scr_inventory_add_item(choose(5182, 5186, 5178, 5196, 5190, 5203, 5177));
        else if (result == 2)
            scr_inventory_add_item(choose(5236, 5192, 5179, 5188, 5191, 5187, 434));
        else if (result == 3)
            scr_inventory_add_item(choose(3661, 1276, 393, 2124, 2697, 2672, 9089, 998, 1293, 175, 5053, 5057, 5060));
        else if (result == 4)
            scr_inventory_add_item(choose(5261, 5047, 5084, 5258, 5260, 5256, 5257, 5252, 5265, 5183, 5253, 5264, 5268, 1238));
    }
}
