function scr_locationRoomEntityDoorsSaveDataGet(arg0)
{
    var _doorDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        ds_map_add(_doorDataMap, "is_execute", is_execute);
        ds_map_add(_doorDataMap, "is_lock", is_lock);
        ds_map_add(_doorDataMap, "is_crime_door", is_crime_door);
        ds_map_add(_doorDataMap, "HP", HP);
        
        if (roomEntityType != "static")
        {
            ds_map_add(_doorDataMap, "object_name", object_get_name(object_index));
            ds_map_add(_doorDataMap, "sprite_name", sprite_get_name(sprite_index));
            ds_map_add(_doorDataMap, "x", x);
            ds_map_add(_doorDataMap, "y", y);
            ds_map_add(_doorDataMap, "LVL", LVL);
            ds_map_add(_doorDataMap, "isQuest", isQuest);
        }
    }
    
    return _doorDataMap;
}
