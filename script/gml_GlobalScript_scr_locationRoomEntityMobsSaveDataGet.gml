function scr_locationRoomEntityMobsSaveDataGet(arg0)
{
    var _mobDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        ds_map_add(_mobDataMap, "x", x);
        ds_map_add(_mobDataMap, "y", y);
        ds_map_add_map(_mobDataMap, "dataMap", saveSelfData());
        
        if (roomEntityType != "static")
            ds_map_add(_mobDataMap, "object_name", object_get_name(object_index));
    }
    
    return _mobDataMap;
}
