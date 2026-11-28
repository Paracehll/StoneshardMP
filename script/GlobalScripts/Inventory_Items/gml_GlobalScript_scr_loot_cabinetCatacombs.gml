function scr_loot_cabinetCatacombs()
{
    var result;
    
    repeat (1 + scr_chance_value(15))
        result = scr_linear_chance(34, 11, 11, 11, 33);
    
    if (result == 1)
        scr_inventory_add_item(choose(5252, 5257, 5084, 1238, 5236, 5234, 5228, 5226, 5231, 5238));
    else if (result == 2)
        scr_inventory_add_item(choose(5187, 5177));
    else if (result == 3)
        scr_inventory_add_item(choose(5224, 5222));
    else if (result == 4)
        scr_inventory_add_item(choose(5186, 5178, 5184, 5181, 5188, 5179));
}
