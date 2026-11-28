function scr_locationRoomEntityContainersSaveDataGet(arg0)
{
    var _containerDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        if (object_is(object_index, 447))
        {
            ds_map_add(_containerDataMap, "loot_script_key", loot_script_key);
            ds_map_add(_containerDataMap, "loot_script_name", script_get_name(loot_script));
        }
        
        ds_map_add(_containerDataMap, "sprite_name", sprite_get_name(sprite_index));
        ds_map_add(_containerDataMap, "image_index", image_index);
        ds_map_add(_containerDataMap, "image_xscale", image_xscale);
        ds_map_add(_containerDataMap, "image_speed", image_speed);
        ds_map_add(_containerDataMap, "is_execute", is_execute);
        ds_map_add(_containerDataMap, "is_lock", is_lock);
        ds_map_add(_containerDataMap, "HP", HP);
        ds_map_add(_containerDataMap, "timestamp", timestamp);
        ds_map_add_list(_containerDataMap, "loot_list", ds_list_clone(loot_list));
        
        if (roomEntityType != "static")
        {
            ds_map_add(_containerDataMap, "x", x);
            ds_map_add(_containerDataMap, "y", y);
            ds_map_add(_containerDataMap, "object_name", object_get_name(object_index));
            ds_map_add(_containerDataMap, "in_grid", in_grid);
            ds_map_add(_containerDataMap, "can_broke", can_broke);
            ds_map_add(_containerDataMap, "LVL", LVL);
            ds_map_add(_containerDataMap, "hasOwner", hasOwner);
        }
    }
    
    return _containerDataMap;
}
