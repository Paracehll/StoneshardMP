function scr_loot_shelfs()
{
    with (o_player)
        lvl = scr_atr("LVL");
    
    var lvl = 1;
    
    with (o_player)
        lvl = clamp(scr_atr("LVL") + random_range(scr_atr("LVL") * 1.5, scr_atr("LVL") * 3.5), 1, 30);
    
    var min_lvl = 0;
    
    repeat (1 + scr_chance_value(15))
    {
        if (scr_chance_value(10))
        {
            repeat (random_range(1, 2))
                scr_inventory_add_item(choose(5224, 5222));
        }
        
        if (scr_chance_value(20))
        {
            repeat (irandom_range(1, 2))
                scr_inventory_add_item(choose(5182, 5183, 5186, 5178, 5184));
        }
        
        if (scr_chance_value(15))
            scr_inventory_add_item(choose(5251, 5268, 5110, 5106, 5107, 5099, 9633, 5684));
        
        if (scr_chance_value(5))
            scr_inventory_add_item(choose(5234, 5236, 5179, 5188, 5203, 5191, 5187, 5240, 5238, 5226, 5231, 5228, 434));
        
        if (scr_chance_value(5))
            scr_inventory_add_item(choose(4871, 1437, 5717, 1110));
    }
}
