function scr_loot_contGeneric()
{
    repeat (1 + scr_chance_value(100) + scr_chance_value(50, 1) + scr_chance_value(25, 1) + scr_chance_value(10, 1))
    {
        if (scr_chance_value(50, 1))
            scr_inventory_add_item(choose(5183, 5253, 5257, 5255, 5249, 5084, 5047, 5267, 5252, 5261, 5251, 5259, 5268, 5265, 5082, 5083, 5086, 5269));
        else if (scr_chance_value(25, 1))
            scr_inventory_add_item(choose(5099, 5110, 5096, 5100, 5106, 5107, 5101, 5112, 5114, 5115, 5094));
        else if (scr_chance_value(15, 1))
            scr_inventory_add_item(choose(5226, 5228, 5230, 5238, 5035, 5277, 5278, 5240, 5234, 5186, 5182, 5178, 5190, 5196));
        else if (scr_chance_value(20))
            scr_inventory_add_weapon(choose("Old Shirt", "Linen Shirt", "Peasant Sash", "Town Gloves", "Copper Ring", "Copper Chain", "Hood", "Peasant Cap", "Leather Vest", "Leather Gloves", "Peasant Shoes", "Sharp Shoes", "Travelling Shoes", "Waistband", "Copper Ring", "Worn Cloak", "Travelling Cloak"), UnknownEnum.Value_1);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
