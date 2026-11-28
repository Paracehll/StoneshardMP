function scr_loot_homesteadCart()
{
    repeat (random_range(1, 2))
        scr_inventory_add_item(choose(5082));
    
    repeat (random_range(0, 1))
        scr_inventory_add_item(choose(5107, 5110, 5099, 5111, 5106));
    
    repeat (2)
        scr_inventory_add_item(choose(5083, 5268, 5084));
}
