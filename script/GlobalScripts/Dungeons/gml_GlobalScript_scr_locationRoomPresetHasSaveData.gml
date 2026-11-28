function scr_locationRoomPresetHasSaveData(arg0, arg1, arg2)
{
    var _hasSaveData = false;
    var _presetDataMap = scr_locationRoomPresetGet(arg0, arg1, arg2, false);
    
    if (_presetDataMap != -1)
        _hasSaveData = ds_map_find_value_ext(_presetDataMap, "entitiesDataMapString", "N/A") != "N/A";
    
    return _hasSaveData;
}
