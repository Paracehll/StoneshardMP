function scr_loot_chickencoop()
{
    repeat (5)
    {
        if (scr_chance_value(33))
            scr_inventory_add_item(1667);
    }
}
