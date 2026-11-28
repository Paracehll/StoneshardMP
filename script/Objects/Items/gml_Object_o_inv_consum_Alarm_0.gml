if (object_index != o_inv_bottle && object_index != o_loot_bottle)
{
    if (is_new)
    {
        ds_map_replace(data, "Name", name);
        ds_map_replace(data, "charge", charge);
        ds_map_replace(data, "identified", identified);
        ds_map_replace(data, "i_index", i_index);
        ds_map_replace(data, "Duration", duration);
        ds_map_replace(data, "MaxDuration", duration);
        ds_map_add_list(data, "Main", __dsDebuggerListCreate());
    }
    else
    {
        if (ds_map_find_value(data, "MaxDuration") == 0)
        {
            ds_map_replace(data, "Duration", duration);
            ds_map_replace(data, "MaxDuration", duration);
        }
        
        name = ds_map_find_value(data, "Name");
        charge = ds_map_find_value(data, "charge");
        
        if (charge < 0 && !duration)
        {
            ds_map_set(data, "charge", 1);
            charge = 1;
        }
        
        identified = ds_map_find_value(data, "identified");
        i_index = ds_map_find_value(data, "i_index");
        
        if (__is_undefined(i_index))
        {
            scr_inventory_change_item_same(object_index);
            exit;
        }
    }
    
    if (max_charge > 1 && !duration)
        draw_charges = true;
    
    sec_charge = charge;
}

price = base_price;
scr_item_crime_pass();
scr_item_delivery_time_pass();

if (can_stack)
    scr_item_stack_build();
