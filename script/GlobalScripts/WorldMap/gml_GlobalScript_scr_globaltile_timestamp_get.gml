function scr_globaltile_timestamp_get(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return -1;
    
    var _timestampsMap = scr_globaltile_get("timestampsMap", arg1, arg2, -1, global.globaltile_lookup_save);
    var _value = -1;
    
    if (_timestampsMap != -1)
        _value = ds_map_find_value_ext(_timestampsMap, arg0, -1);
    
    return _value;
}
