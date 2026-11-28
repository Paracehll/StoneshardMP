function scr_loot_shelfs_p()
{
    with (o_player)
        lvl = scr_atr("LVL");
    
    var lvl = 1;
    
    with (o_player)
        lvl = clamp(scr_atr("LVL") + random_range(scr_atr("LVL") * 1.5, scr_atr("LVL") * 3.5), 1, 30);
    
    repeat (1 + scr_chance_value(15))
    {
        if (scr_chance_value(25))
        {
            var weapon = scr_loot_weapon();
            var armor = scr_loot_armor();
            var _item = choose(weapon, armor);
            
            with (scr_inventory_add_weapon(scr_find_weapon_params(4, 10, _item)))
                scr_inv_atr_set("Duration", irandom_range(51, 75));
        }
        
        if (scr_chance_value(15))
            scr_inventory_add_item(choose(5224, 5222));
        
        if (scr_chance_value(20))
        {
            repeat (irandom_range(1, 2))
                scr_inventory_add_item(choose(5182, 5186, 5178));
        }
        
        if (scr_chance_value(10))
            scr_inventory_add_item(choose(5197, 5198, 5200));
        
        if (scr_chance_value(10))
            scr_inventory_add_item(choose(5234, 5236, 5179, 5188));
    }
}
