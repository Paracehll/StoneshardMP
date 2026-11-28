function scr_locationRoomEntityContainersSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        if (object_is(object_index, 447))
        {
            loot_script_key = ds_map_find_value_ext(arg1, "loot_script_key", loot_script_key);
            loot_script = script_get_index(ds_map_find_value_ext(arg1, "loot_script_name", "N/A"), loot_script);
        }
        
        sprite_index = sprite_get_index(ds_map_find_value_ext(arg1, "sprite_name", "N/A"), sprite_index);
        image_index = ds_map_find_value_ext(arg1, "image_index", image_index);
        image_xscale = ds_map_find_value_ext(arg1, "image_xscale", image_xscale);
        image_speed = ds_map_find_value_ext(arg1, "image_speed", image_speed);
        is_execute = ds_map_find_value_ext(arg1, "is_execute", is_execute);
        is_lock = ds_map_find_value_ext(arg1, "is_lock", is_lock);
        HP = ds_map_find_value_ext(arg1, "HP", HP);
        timestamp = ds_map_find_value_ext(arg1, "timestamp", timestamp);
        var _loot_list = ds_map_find_value_ext(arg1, "loot_list", -1);
        
        if (_loot_list != -1)
        {
            loot_list = __dsDebuggerListDestroy(loot_list);
            loot_list = ds_list_clone(_loot_list);
        }
        
        if (roomEntityType != "static")
        {
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", y);
            in_grid = ds_map_find_value_ext(arg1, "in_grid", in_grid);
            can_broke = ds_map_find_value_ext(arg1, "can_broke", can_broke);
            LVL = ds_map_find_value_ext(arg1, "LVL", LVL);
            hasOwner = ds_map_find_value_ext(arg1, "hasOwner", hasOwner);
        }
        
        event_user(10);
    }
}
