function scr_loot_bandithideoutChest()
{
    scr_inventory_add_item(5086);
    
    with (scr_inventory_add_item(4774))
        scr_container_add_gold(irandom_range(75, 225));
    
    scr_inventory_add_item(5217);
    scr_inventory_add_item(choose(5048, 5050, 175, 5104, 5105));
    scr_inventory_add_item(choose(5082, 5084, 5057, 5052, 5068));
    
    repeat (2)
        scr_inventory_add_item(5058);
    
    scr_random_speech("containerRich");
}
