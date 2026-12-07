function scr_globaltile_delete_map(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY, arg3 = 0)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _tileMap = scr_globaltile_get_tile(arg1, arg2, arg3);
    
    if (_tileMap != -1)
    {
        var _map = ds_map_find_value(_tileMap, arg0);
        
        if (!__is_undefined(_map))
        {
            if (ds_map_is_map(_tileMap, arg0))
                _map = __dsDebuggerMapDestroy(_map);
            
            ds_map_delete(_tileMap, arg0);
        }
    }
}
