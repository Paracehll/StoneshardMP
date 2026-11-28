function scr_loot_cartBooze()
{
    scr_inventory_add_item(choose(4873));
    scr_inventory_add_item(choose(5217));
    scr_inventory_add_item(choose(5218));
    
    repeat (random_range(2, 3))
        scr_inventory_add_item(choose(5084));
    
    scr_inventory_add_item(choose(874));
    scr_inventory_add_item(choose(1596));
}
