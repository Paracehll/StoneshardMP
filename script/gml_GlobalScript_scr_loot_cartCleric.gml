function scr_loot_cartCleric()
{
    scr_inventory_add_item(choose(2672));
    scr_inventory_add_item(choose(2697));
    
    repeat (random_range(0, 2))
        scr_inventory_add_item(choose(5213));
    
    repeat (random_range(2, 4))
        scr_inventory_add_item(choose(3661));
}
