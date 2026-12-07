function scr_globaltile_get(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY, arg3 = -4, arg4 = global.globaltile_lookup_all)
{
    if (0 || global.playerGridX == -4)
        return arg3;
    
    var _lookupArrayLength = array_length(arg4);
    var _value = undefined;
    
    for (var _i = 0; _i < _lookupArrayLength; _i++)
    {
        var _tileMap = scr_globaltile_get_tile(arg1, arg2, arg4[_i]);
        
        if (_tileMap != -1)
            _value = ds_map_find_value(_tileMap, arg0);
        
        if (!__is_undefined(_value))
            break;
    }
    
    return __is_undefined(_value) ? arg3 : _value;
}
