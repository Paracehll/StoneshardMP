function scr_loot_cartWinery()
{
    scr_inventory_add_item(choose(178));
    
    repeat (2)
        scr_inventory_add_item(choose(5213));
    
    scr_inventory_add_item(choose(5214));
    
    repeat (random_range(2, 3))
        scr_inventory_add_item(choose(4964));
    
    scr_inventory_add_item(choose(1596));
}
