function scr_locationRoomPresetFlagGet(arg0, arg1, arg2, arg3, arg4 = false)
{
    var _presetDataMap = scr_locationRoomPresetGet(arg0, arg1, arg2, false);
    
    if (_presetDataMap == -1)
        return arg4;
    else
        return (ds_map_find_value(_presetDataMap, "flags") & arg3) == arg3;
}
