function scr_locationRoomEntityMarksSaveDataGet(arg0)
{
    var _markDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        ds_map_add(_markDataMap, "duration", duration);
        ds_map_add(_markDataMap, "is_execute", is_execute);
        
        if (object_is(object_index, 7931))
        {
            ds_map_add(_markDataMap, "locate", locate);
            ds_map_add(_markDataMap, "is_disarm", is_disarm);
            ds_map_add(_markDataMap, "faction_key", faction_key);
        }
        
        if (object_is(object_index, 5681))
        {
            ds_map_add(_markDataMap, "activation_duration", activation_duration);
            ds_map_add(_markDataMap, "is_activate", is_activate);
        }
        
        if (instance_exists(target) && restore_target)
            ds_map_add(_markDataMap, "target_position", string(target.x) + "/" + string(target.y));
        
        if (instance_exists(owner) && restore_owner)
            ds_map_add(_markDataMap, "owner_position", string(owner.x) + "/" + string(owner.y));
        
        if (roomEntityType != "static")
        {
            ds_map_add(_markDataMap, "x", x);
            ds_map_add(_markDataMap, "y", y);
            ds_map_add(_markDataMap, "object_name", object_get_name(object_index));
        }
    }
    
    return _markDataMap;
}
