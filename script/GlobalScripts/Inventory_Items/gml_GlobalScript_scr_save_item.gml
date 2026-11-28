function scr_save_item(arg0, arg1, arg2, arg3)
{
    __dsDebuggerListClear(arg0);
    
    if (arg2 && global.inv_select)
    {
        with (o_inv_slot)
        {
            if (select && instance_exists(owner))
            {
                scr_item_select(false);
                scr_inventory_add(owner.object_index);
                break;
            }
        }
    }
    
    with (o_inv_slot)
    {
        if (owner == arg1 && !select)
        {
            var _equipped_slot_name = "N/A";
            var _container_index = -4;
            var _cell_index = -4;
            
            if (equipped || is_deactivated)
            {
                _equipped_slot_name = object_get_name(guiParent.object_index);
            }
            else
            {
                _container_index = scr_inventory_cell_get_container_index(guiParent);
                _cell_index = scr_inventory_cell_get_index(guiParent);
            }
            
            var _id_name = object_get_name(object_index);
            
            if (object_index == o_inv_slot)
                _id_name = ds_map_find_value(data, "idName");
            
            __show_debug_message(string(_id_name) + "| CONTAINER INDEX: " + string(_container_index) + " CELL INDEX: " + string(_cell_index));
            var _item = scr_save_item_single(_id_name, ds_map_clone(data), _container_index, _cell_index, i_index, charge, stack, equipped, is_deactivated, _equipped_slot_name);
            ds_list_add(arg0, _item);
            
            if (arg3)
                scr_item_destroy(id, false);
        }
        else if (select && arg1 == owner)
        {
            if (!scr_inventory_add(4748))
            {
                forced_drop = true;
                event_user(15);
            }
        }
    }
    
    if (arg3)
    {
        if (instance_exists(o_container_quiver))
        {
            if (instance_is(arg1, 4761))
                scr_sort_item_in_container(arg0);
        }
        else if (instance_exists(o_container_sling_ammo))
        {
            if (instance_is(arg1, 1203))
                scr_sort_sling_quiver(arg0, o_container_sling_ammo.container_size * 2);
        }
    }
    
    var _list_size = ds_list_size(arg0);
    
    for (var i = 0; i < _list_size; i++)
        ds_list_mark_as_list(arg0, i);
    
    return arg0;
}
