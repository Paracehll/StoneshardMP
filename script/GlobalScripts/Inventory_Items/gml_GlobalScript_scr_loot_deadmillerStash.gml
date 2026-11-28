function scr_loot_deadmillerStash()
{
    scr_inventory_add_item(5069);
    scr_inventory_add_item(4776, id, irandom_range(2, 20));
    scr_inventory_add_item(4776, id, irandom_range(1, 5));
    
    with (scr_inventory_add_item(4774))
        scr_container_add_gold(irandom_range(350, 500));
    
    scr_inventory_add_item(5217);
    scr_inventory_add_item(choose(5052, 5057, 5056));
    
    repeat (2)
        scr_inventory_add_item(5068);
    
    if (scr_chance_value(50))
        scr_inventory_add_item(choose(5038, 5043, 9685, 9687));
    
    scr_random_speech("containerRich");
}
