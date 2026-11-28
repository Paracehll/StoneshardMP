function scr_loot_hideoutshelves()
{
    if (scr_chance_value(20))
        scr_inventory_add_item(choose(9685, 9687));
    
    scr_inventory_add_item(choose(4827, 4823, 4102, 2102));
}
