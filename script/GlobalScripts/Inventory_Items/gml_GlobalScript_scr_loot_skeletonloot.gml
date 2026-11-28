function scr_loot_skeletonloot()
{
    repeat (1)
    {
        if (scr_chance_value(35))
        {
            repeat (random_range(1, 2))
                scr_inventory_add_item(choose(5086, 5268, 5249, 5252, 5236, 5265, 5257, 5255, 4774, 5084));
        }
        
        if (scr_chance_value(10))
            scr_inventory_add_item(4776, id, irandom_range(3, 10));
        else if (scr_chance_value(5, 1))
            scr_inventory_add_item(choose(5081));
        
        if (scr_chance_value(5, 1))
        {
            with (scr_inventory_add_weapon(choose("Lute", "Chain"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", irandom_range(60, 85));
        }
        else if (scr_chance_value(5, 1))
        {
            scr_inventory_add_item(choose(5067, 5055, 5081, 5055));
        }
        else if (scr_chance_value(15, 1))
        {
            scr_inventory_add_item(choose(5069));
        }
        else if (scr_chance_value(5))
        {
            with (scr_inventory_add_weapon(scr_find_weapon_params(1, 5, scr_loot_weapon())))
                scr_inv_atr_set("Duration", irandom_range(5, 25));
        }
        else if (scr_chance_value(5))
        {
            with (scr_inventory_add_weapon(scr_find_weapon_params(1, 5, scr_loot_armor())))
                scr_inv_atr_set("Duration", irandom_range(5, 25));
        }
    }
}

function tcorpse2_loot()
{
    if (scr_chance_value(33))
        scr_inventory_add_weapon(choose("Steel Signet", "Brass Ring", "Brass Signet", "Silver Ring"));
    
    with (scr_inventory_add_weapon(choose("Rusted Shackles"), UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", irandom(50));
}

function tcorpse3_loot()
{
    if (choose(0, 1))
        scr_inventory_add_weapon("Golden Ring");
    
    with (scr_inventory_add_weapon(choose("Rusted Shackles"), UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", irandom(50));
}

function tcorpse4_loot()
{
    if (scr_chance_value(33))
        scr_inventory_add_weapon(choose("Copper Ring", "Copper Chain"));
    
    with (scr_inventory_add_weapon(choose("Rusted Shackles"), UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", irandom(50));
}

function tcorpse5_loot()
{
    if (scr_chance_value(33))
        scr_inventory_add_weapon(choose("Fang Amulet"));
}

function tcorpse_loot()
{
    scr_inventory_add_weapon("Peasant Sash", UnknownEnum.Value_1);
}

enum UnknownEnum
{
    Value_1 = 1
}
