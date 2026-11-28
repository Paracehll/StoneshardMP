function scr_loot_contRich()
{
    repeat (1 + scr_chance_value(100) + scr_chance_value(50, 1) + scr_chance_value(25, 1) + scr_chance_value(10, 1))
    {
        if (scr_chance_value(35, 1))
            scr_inventory_add_item(choose(5183, 5253, 5257, 5255, 5249, 5084, 5047, 5267, 5252, 5261, 5251, 5259, 5268, 5265, 5082));
        else if (scr_chance_value(25, 1))
            scr_inventory_add_item(choose(5119, 5117, 5122, 5069, 5068, 5052, 5055, 5084, 5082, 5048, 5050, 5047, 5058, 5081, 175));
        else if (scr_chance_value(15, 1))
            scr_inventory_add_item(choose(5104, 5102, 5105, 5111, 5101, 5080, 5085, 5091, 5087, 5094));
        else if (scr_chance_value(15, 1))
            scr_inventory_add_item(choose(5226, 5228, 5238, 5035, 5234, 5186, 5182, 5178, 5190, 5196));
        else if (scr_chance_value(35))
            scr_inventory_add_weapon(choose("Leather Jacket", "Townsman Garment", "Doublet", "Padded Leather Vest", "Padded Doublet", "Tied Gloves", "Leather Gloves", "Leather Bracers", "Town Shoes", "Hide Boots", "Leather Belt", "Silver Ring", "Golden Ring", "Brass Ring", "Brass Signet", "Brass Agate Ring", "Bronze Ring With Amethyst", "Ornate Silver Ring", "Amber Amulet", "Travelling Cloak"), UnknownEnum.Value_1);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
