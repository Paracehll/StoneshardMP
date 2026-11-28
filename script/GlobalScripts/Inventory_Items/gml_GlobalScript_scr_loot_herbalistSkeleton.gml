function scr_loot_herbalistSkeleton()
{
    scr_inventory_add_item(choose(5196, 5192));
    scr_inventory_add_item(choose(5156, 5166, 5163, 5147, 5148));
    scr_inventory_add_item(4776, id, irandom_range(3, 10));
    
    with (scr_inventory_add_weapon("Healer Staff", UnknownEnum.Value_3))
        scr_inv_atr_set("Duration", irandom_range(75, 85));
}

enum UnknownEnum
{
    Value_3 = 3
}
