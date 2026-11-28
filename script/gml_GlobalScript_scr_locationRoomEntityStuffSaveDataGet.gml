function scr_locationRoomEntityStuffSaveDataGet(arg0)
{
    var _stuffDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        ds_map_add(_stuffDataMap, "sprite_name", sprite_get_name(sprite_index));
        ds_map_add(_stuffDataMap, "image_index", image_index);
        ds_map_add(_stuffDataMap, "image_xscale", image_xscale);
        ds_map_add(_stuffDataMap, "image_speed", image_speed);
        ds_map_add(_stuffDataMap, "is_execute", is_execute);
        ds_map_add(_stuffDataMap, "is_lock", is_lock);
        ds_map_add(_stuffDataMap, "HP", HP);
        ds_map_add(_stuffDataMap, "timestamp", timestamp);
        
        if (roomEntityType != "static")
        {
            ds_map_add(_stuffDataMap, "object_name", object_get_name(object_index));
            ds_map_add(_stuffDataMap, "x", x);
            ds_map_add(_stuffDataMap, "y", y);
            ds_map_add(_stuffDataMap, "in_grid", in_grid);
            ds_map_add(_stuffDataMap, "can_broke", can_broke);
            ds_map_add(_stuffDataMap, "LVL", LVL);
            ds_map_add(_stuffDataMap, "hasOwner", hasOwner);
        }
    }
    
    return _stuffDataMap;
}
