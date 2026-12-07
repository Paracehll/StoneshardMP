function scr_loot_leprosoriumShelf()
{
    var cat1 = choose(5186, 5178, 5182, 5190);
    var cat2 = choose(5183, 5082, 5084, 5083, 5268);
    scr_inventory_add_weapon("Plague Doctor Mask", UnknownEnum.Value_6);
    scr_inventory_add_item(choose(cat1, cat2));
}

enum UnknownEnum
{
    Value_6 = 6
}
