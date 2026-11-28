var lvl = 1;

with (o_player)
    lvl = scr_atr("LVL");

with (scr_container_create(4756))
{
    name = ds_list_find_value(global.inv_text, 18);
    
    with (scr_inventory_add_item(4804))
        charge = 5;
    
    with (scr_inventory_add_item(4995))
    {
        index = 0;
        i_index = index;
    }
    
    scr_inventory_add_item(5207);
    scr_inventory_add_weapon(scr_find_weapon_params(0, lvl, "Head"));
    scr_inventory_add_weapon(scr_find_weapon_params(0, lvl, "Chest"));
    scr_inventory_add_item(5187);
}

instance_destroy();
