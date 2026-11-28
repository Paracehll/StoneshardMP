function scr_locationRoomPresetDelete(arg0, arg1, arg2)
{
    var _roomDataMap = scr_locationRoomGet(arg0, arg1);
    var _presetDataMap = -1;
    
    if (_roomDataMap != -1)
    {
        _presetDataMap = ds_map_find_value_ext(_roomDataMap, arg2, -1);
        
        if (_presetDataMap != -1)
        {
            _presetDataMap = __dsDebuggerMapDestroy(_presetDataMap);
            ds_map_delete(_roomDataMap, arg2);
        }
    }
}
