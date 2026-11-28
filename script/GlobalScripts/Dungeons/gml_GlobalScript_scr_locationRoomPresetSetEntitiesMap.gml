function scr_locationRoomPresetSetEntitiesMap(arg0, arg1, arg2, arg3)
{
    var _presetDataMap = scr_locationRoomPresetGet(arg0, arg1, arg2, true);
    
    if (_presetDataMap != -1)
        ds_map_set(_presetDataMap, "entitiesDataMapString", json_encode(arg3));
}
