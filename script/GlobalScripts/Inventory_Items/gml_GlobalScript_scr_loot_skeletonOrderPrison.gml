function scr_loot_skeletonOrderPrison()
{
    repeat (1)
    {
        with (scr_inventory_add_weapon(choose("Rusted Shackles"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(25, 75));
        
        if (scr_chance_value(50))
        {
            scr_inventory_add_item(choose(5268, 5249, 5257, 5255, 4774));
        }
        else if (scr_chance_value(50, 1))
        {
            scr_inventory_add_item(choose(5069, 5067, 5055, 5061, 5055));
        }
        else if (scr_chance_value(35, 1))
        {
            with (scr_inventory_add_weapon(choose("Apprentice Mage Cowl", "Wanderer Cowl", "Luxorious Belt", "Fancy Sash", "Waistband", "Bronze Ring With Amethyst", "Golden Ring", "Ornate Silver Ring", "Silver Jade Ring", "Brass Agate Ring"), choose(UnknownEnum.Value_1, UnknownEnum.Value_2, UnknownEnum.Value_3)))
                scr_inv_atr_set("Duration", irandom_range(25, 60));
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3
}
