function scr_globaltile_timestamp_clear(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _timestampsMap = scr_globaltile_get("timestampsMap", arg0, arg1, -1, global.globaltile_lookup_save);
    
    if (_timestampsMap != -1)
        __dsDebuggerMapClear(_timestampsMap);
}
