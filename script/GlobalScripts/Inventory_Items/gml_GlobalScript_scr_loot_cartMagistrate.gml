function scr_loot_cartMagistrate()
{
    repeat (random_range(1, 2))
        scr_inventory_add_item(choose(5082));
    
    repeat (random_range(0, 2))
        scr_inventory_add_item(choose(5214));
    
    repeat (3)
        scr_inventory_add_item(choose(5058));
}
