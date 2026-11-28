function scr_loot_interactive_grave_digged()
{
    var lvl = scr_atr("LVL");
    
    if (scr_chance_value(20))
        scr_inventory_add_item(choose(5038, 5043, 9685, 9687));
    
    if (scr_chance_value(75))
        scr_inventory_add_item(choose(5241));
    
    if (scr_chance_value(75))
        scr_inventory_add_item(choose(5244));
    
    if (scr_chance_value(75))
        scr_inventory_add_item(choose(5245));
    
    if (scr_chance_value(100))
    {
        repeat (random_range(1, 2))
            scr_inventory_add_item(choose(5246));
    }
    
    if (scr_chance_value(75))
    {
        repeat (random_range(1, 2))
            scr_inventory_add_item(choose(5247));
    }
    
    if (scr_chance_value(50))
    {
        repeat (irandom_range(1, 2))
            scr_inventory_add_item(choose(5086, 5268, 5249, 5252, 5253, 5265));
    }
    
    if (scr_chance_value(50))
        scr_inventory_add_item(4776, id, irandom_range(5, 25));
    
    if (scr_chance_value(20))
    {
        with (scr_inventory_add_item(4774))
            scr_container_add_gold(25 + irandom(25));
    }
    
    if (scr_chance_value(10))
        scr_inventory_add_item(choose(5053, 5081, 5055, 5057, 5052, 5068, 5083, 5082, 5064, 5067));
    
    if (scr_chance_value(10))
    {
        repeat (irandom_range(0, 2))
            scr_inventory_add_item(choose(5069));
    }
    
    if (scr_chance_value(1))
        scr_inventory_add_item(choose(5038, 5043));
    
    if (scr_chance_value(50))
    {
        with (scr_inventory_add_weapon(choose("Peasant Cap", "Peasant Hat", "Hood", "Old Shirt", "Linen Shirt", "Peasant Sash", "Peasant Shoes", "Sharp Shoes", "Riding Boots", "Travelling Shoes", "Travelling Cloak", "Padded Coif", "Arming Cap", "Forester Hat", "Townsman Garment", "Doublet", "Leather Vest", "Padded Leather Vest", "Padded Doublet"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(15, 49));
    }
    else if (scr_chance_value(35))
    {
        with (scr_inventory_add_weapon(scr_find_weapon_params(2, lvl + 4, choose(scr_loot_weapon()), scr_loot_armor())))
            scr_inv_atr_set("Duration", irandom_range(5, 25));
    }
    else if (scr_chance_value(20))
    {
        var weapons = choose("Norse Blade", "Jarl Blade", "Norse Axe", "Barbaric Axe", "Skadian Bludgeon", "Norse Longaxe", "Norse Bow", "Norse Spear", "Nistrian Rhomphaia", "Skadian Sovnya", "Dwarven Staff", "Skadian Staff");
        var armor = choose("Dwarven Shield A", "Dwarven Shield B", "Dwarven Shield C", "Elven Kalkan", "Nistrian Shield", "Elven Garment", "Lamellar Quilted Coat", "Apprentice Mage Robe", "Splint Vambraces", "Norse Boots", "Fancy Sash", "Luxorious Belt", "Knightly Girdle", "Chain Belt", "Ruby Sash", "Mystic Belt", "Duelist Doublet", "Pourpoint");
        
        with (scr_inventory_add_weapon(choose(weapons, armor)))
            scr_inv_atr_set("Duration", irandom_range(15, 50));
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
