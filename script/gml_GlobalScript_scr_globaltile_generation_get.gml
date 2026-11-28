function scr_globaltile_generation_get(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY, arg3 = undefined)
{
    if (0 || global.playerGridX == -4)
        return arg3;
    
    var _generationDataMap = scr_globaltile_get("generationDataMap", arg1, arg2, -1, global.globaltile_lookup_save);
    var _value = arg3;
    
    if (_generationDataMap != -1)
        _value = ds_map_find_value_ext(_generationDataMap, arg0, arg3);
    
    return _value;
}
