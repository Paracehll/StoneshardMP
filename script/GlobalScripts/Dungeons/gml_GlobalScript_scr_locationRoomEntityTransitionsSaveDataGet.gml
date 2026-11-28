function scr_locationRoomEntityTransitionsSaveDataGet(arg0)
{
    var _transitionDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        ds_map_add(_transitionDataMap, "is_lock", is_lock);
        ds_map_add(_transitionDataMap, "is_crime_door", is_crime_door);
        ds_map_add(_transitionDataMap, "sprite_name", sprite_get_name(sprite_index));
        ds_map_add(_transitionDataMap, "image_index", image_index);
        ds_map_add(_transitionDataMap, "image_speed", image_speed);
        ds_map_add(_transitionDataMap, "image_xscale", image_xscale);
        
        if (roomEntityType != "static")
        {
            ds_map_add(_transitionDataMap, "x", x);
            ds_map_add(_transitionDataMap, "y", y);
            ds_map_add(_transitionDataMap, "object_name", object_get_name(object_index));
        }
    }
    
    return _transitionDataMap;
}
