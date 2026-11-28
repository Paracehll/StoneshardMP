function scr_globaltile_timestamp_set(arg0, arg1, arg2 = global.playerGridX, arg3 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _timestampsMap = scr_globaltile_get("timestampsMap", arg2, arg3, -1, global.globaltile_lookup_save);
    
    if (_timestampsMap == -1)
    {
        _timestampsMap = __dsDebuggerMapCreate();
        scr_globaltile_set_map("timestampsMap", _timestampsMap, arg2, arg3);
    }
    
    ds_map_set(_timestampsMap, arg0, arg1);
}
