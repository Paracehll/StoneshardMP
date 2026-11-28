function scr_locationRoomEntityLootSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        if (roomEntityType != "static")
        {
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", y);
            event_user(2);
            update_depth = ds_map_find_value_ext(arg1, "update_depth", update_depth);
            depthshift = ds_map_find_value_ext(arg1, "depthshift", depthshift);
            i_index = ds_map_find_value_ext(arg1, "i_index", image_index);
            image_index = i_index;
            image_xscale = ds_map_find_value_ext(arg1, "image_xscale", image_xscale);
            image_yscale = ds_map_find_value_ext(arg1, "image_yscale", image_yscale);
            image_angle = ds_map_find_value_ext(arg1, "image_angle", image_angle);
            charge = ds_map_find_value_ext(arg1, "charge", charge);
            stack = ds_map_find_value_ext(arg1, "stack", stack);
            var _dataMap = ds_map_find_value_ext(arg1, "dataMap", -1);
            
            if (_dataMap != -1)
            {
                _dataMap = ds_map_clone(_dataMap);
                ds_map_set(_dataMap, "Name", ds_map_find_value_ext(data, "Name", "N/A"));
                data = __dsDebuggerMapDestroy(data);
                data = _dataMap;
            }
            
            if (object_index != o_weapon_loot)
            {
                is_new = false;
                event_user(1);
            }
            else
            {
                scr_inventory_get_weapon_number(ds_map_find_value_ext(data, "idName", "N/A"));
                event_perform_object(inv_object, ev_other, ev_user7);
            }
        }
    }
}
