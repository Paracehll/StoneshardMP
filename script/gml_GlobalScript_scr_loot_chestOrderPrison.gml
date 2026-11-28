function scr_loot_chestOrderPrison()
{
    scr_inventory_add_item(9358);
    scr_inventory_add_item(choose(998, 1293, 9089));
    scr_inventory_add_item(choose(686, 4387));
    
    with (scr_inventory_add_weapon(choose("Morion Ring"), UnknownEnum.Value_3))
        scr_inv_atr_set("Duration", irandom_range(75, 90));
    
    scr_inventory_add_item(1997);
    
    if (scr_chance_value(33))
        scr_inventory_add_item(choose(9685, 9687));
    
    scr_random_speech("containerRich");
}

enum UnknownEnum
{
    Value_3 = 3
}
