with (scr_container_create(4756))
{
    name = ds_list_find_value(global.inv_text, 17);
    
    with (scr_inventory_add_item(4804))
        charge = 6;
}

instance_destroy();
