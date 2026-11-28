function scr_locationRoomEntityTriggersSaveDataGet(arg0)
{
    var _triggerDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        if (roomEntityType != "static")
        {
            ds_map_add(_triggerDataMap, "x", x);
            ds_map_add(_triggerDataMap, "y", y);
            ds_map_add(_triggerDataMap, "image_xscale", image_xscale);
            ds_map_add(_triggerDataMap, "image_yscale", image_yscale);
            ds_map_add(_triggerDataMap, "object_name", object_get_name(object_index));
        }
    }
    
    return _triggerDataMap;
}
