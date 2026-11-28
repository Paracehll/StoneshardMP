function scr_globaltile_get_tile(arg0 = global.playerGridX, arg1 = global.playerGridY, arg2 = 0, arg3 = false)
{
    if (0 || global.playerGridX == -4)
        return -1;
    
    if (!scr_isInBoundsPoint(arg0, arg1, 0, 0, global.worldWidth - 1, global.worldHeight - 1))
        return -1;
    
    var _tileMap = -1;
    
    switch (arg2)
    {
        case 0:
            var _tileTag = scr_globaltile_get_tile_tag(arg0, arg1);
            _tileMap = ds_map_find_value_ext(global.globalmapLocationsDataMap, _tileTag, -1);
            
            if (arg3 && _tileMap == -1)
            {
                _tileMap = __dsDebuggerMapCreate();
                ds_map_add_map(global.globalmapLocationsDataMap, _tileTag, _tileMap);
            }
            
            break;
        
        case 1:
            _tileMap = ds_grid_get_ext(global.terrainGrid, arg0, arg1, -1);
            
            if (arg3 && _tileMap == -1)
            {
                _tileMap = __dsDebuggerMapCreate();
                ds_grid_set(global.terrainGrid, arg0, arg1, _tileMap);
            }
            
            break;
    }
    
    return _tileMap;
}
