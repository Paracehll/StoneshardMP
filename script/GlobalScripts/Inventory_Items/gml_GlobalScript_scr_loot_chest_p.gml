function scr_loot_chest_p()
{
    with (o_player)
        lvl = scr_atr("LVL");
    
    var lvl = 1;
    
    with (o_player)
        lvl = clamp(scr_atr("LVL") + random_range(scr_atr("LVL") + 2, scr_atr("LVL") + 6), 1, 30);
    
    var min_lvl = 0;
    
    repeat (1 + scr_chance_value(25) + scr_chance_value(10))
    {
        if (scr_chance_value(33))
        {
            var weapon = scr_loot_weapon();
            var armor = scr_loot_armor();
            var _item = choose(weapon, armor);
            
            with (scr_inventory_add_weapon(scr_find_weapon_params(4, 8, _item)))
                scr_inv_atr_set("Duration", irandom_range(60, 75));
        }
        
        if (scr_chance_value(20))
        {
            repeat (random_range(1, 2))
                scr_inventory_add_item(choose(5224, 5222));
        }
        
        if (scr_chance_value(10))
            scr_inventory_add_item(5177);
        
        if (scr_chance_value(30))
        {
            repeat (random_range(1, 2))
                scr_inventory_add_item(choose(5186, 5178, 5184, 5197, 5203, 5200));
        }
        
        if (scr_chance_value(35))
            scr_inventory_add_item(choose(5209, 5213, 5214, 5217));
    }
}
