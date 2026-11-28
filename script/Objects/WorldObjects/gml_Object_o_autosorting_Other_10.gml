if (instance_exists(o_invisible_skill))
    exit;

with (owner_object)
{
    if (active)
    {
        with (o_inv_slot)
        {
            if (owner == other.id && can_stack && !equipped && !is_deactivated && __is_undefined(ds_map_find_value(data, "delivery_time")))
                scr_inventory_stack(other.id, id, true, true, false);
        }
        
        with (o_db_crowbar)
            event_user(6);
        
        scr_inventory_sort(id);
    }
}
