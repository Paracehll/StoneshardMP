function scr_loot_dungeonshelf_p()
{
    repeat (1 + scr_chance_value(15, 1) + scr_chance_value(5, 1))
    {
        var result = scr_linear_chance(80, 2, 2, 6, 6, 4);
        
        if (result == 1)
            scr_inventory_add_item(5177);
        else if (result == 2)
            scr_inventory_add_item(choose(5254, 5261, 5258, 5260, 5256));
        else if (result == 3)
            scr_inventory_add_item(choose(5234, 5232));
        else if (result == 4)
            scr_inventory_add_item(choose(5186, 5178, 5185, 5200, 5197));
        else if (result == 5)
            scr_inventory_add_item(choose(5152, 5159, 5147, 5156, 5151, 5148));
    }
}
