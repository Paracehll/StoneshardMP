function scr_globaltile_delete_tile(arg0 = global.playerGridX, arg1 = global.playerGridY, arg2 = 0)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    switch (arg2)
    {
        case 0:
            var _tileTag = scr_globaltile_get_tile_tag(arg0, arg1);
            var _tileMap = ds_map_find_value_ext(global.globalmapLocationsDataMap, _tileTag, -1);
            
            if (_tileMap != -1)
            {
                _tileMap = __dsDebuggerMapDestroy(_tileMap);
                ds_map_delete(global.globalmapLocationsDataMap, _tileTag);
            }
            
            break;
        
        case 1:
            var _tileMap = ds_grid_get_ext(global.terrainGrid, arg0, arg1, -1);
            
            if (_tileMap != -1)
            {
                _tileMap = __dsDebuggerMapDestroy(_tileMap);
                ds_grid_set(global.terrainGrid, arg0, arg1, -1);
            }
            
            break;
    }
}
