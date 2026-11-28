function scr_loot_drop_saved(arg0 = false, arg1 = -4)
{
    if (arg1 == -4)
        arg1 = loot_list;
    
    var _size = ds_list_size(arg1);
    
    for (var j = 0; j < _size; j++)
    {
        var list = ds_list_find_value(arg1, j);
        var _asset = __asset_get_index(ds_list_find_value(list, 0));
        
        if (_asset != -1)
            ds_list_set(list, 0, _asset);
        
        var _item = ds_list_find_value(list, 0);
        var _script, _obj;
        
        if (!is_real(_item))
        {
            _script = scr_weapon_loot;
            _obj = _item;
        }
        else
        {
            if (arg0 && object_is_ancestor(_item, o_inv_dish_with_plates) && ds_list_find_value(list, 4) == 0)
                continue;
            
            _script = scr_loot;
            var _str_obj = object_get_name(_item);
            _obj = __asset_get_index("o_loot_" + string_replace(_str_obj, "o_inv_", ""));
        }
        
        with (script_execute(_script, _obj, x, y, 100))
        {
            var _name = ds_map_find_value(data, "Name");
            is_new = false;
            data = __dsDebuggerMapDestroy(data);
            data = ds_map_clone(ds_list_find_value(list, 1));
            
            if (is_real(_item))
            {
                i_index = ds_list_find_value(list, 4);
                stack = ds_list_find_value(list, 6);
                image_index = i_index;
                
                if (!__is_undefined(_name))
                    ds_map_replace(data, "Name", _name);
            }
            else
            {
                idName = ds_map_find_value(data, "idName");
                type = scr_weapon_array_get_simple("Slot");
                ds_map_replace(data, "Duration", ds_map_find_value(data, "Duration") * 0.15);
                scr_inventory_get_weapon_number(_item);
                event_perform_object(o_inv_slot, ev_other, ev_user7);
            }
            
            event_user(1);
        }
    }
}
