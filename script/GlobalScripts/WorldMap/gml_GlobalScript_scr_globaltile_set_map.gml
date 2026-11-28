function scr_globaltile_set_map(arg0, arg1, arg2 = global.playerGridX, arg3 = global.playerGridY, arg4 = 0)
{
    if (0 || global.playerGridX == -4)
    {
        arg1 = __dsDebuggerMapDestroy(arg1);
        exit;
    }
    
    var _tileMap = scr_globaltile_get_tile(arg2, arg3, arg4, true);
    
    if (_tileMap != -1)
    {
        var _mapPrevious = ds_map_find_value(_tileMap, arg0);
        
        if (!__is_undefined(_mapPrevious))
        {
            if (ds_map_is_map(_tileMap, arg0))
                _mapPrevious = __dsDebuggerMapDestroy(_mapPrevious);
            
            ds_map_delete(_tileMap, arg0);
        }
        
        ds_map_add_map(_tileMap, arg0, arg1);
    }
}
