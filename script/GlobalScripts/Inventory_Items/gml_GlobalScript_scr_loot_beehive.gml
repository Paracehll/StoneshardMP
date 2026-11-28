function scr_loot_beehive()
{
    repeat (irandom_range(1, 2))
        scr_inventory_add_item(choose(2015));
}
