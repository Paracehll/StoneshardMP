function scr_globaltile_timestamp_delete(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _timestampsMap = scr_globaltile_get("timestampsMap", arg1, arg2, -1, global.globaltile_lookup_save);
    
    if (_timestampsMap != -1)
        ds_map_delete(_timestampsMap, arg0);
}
