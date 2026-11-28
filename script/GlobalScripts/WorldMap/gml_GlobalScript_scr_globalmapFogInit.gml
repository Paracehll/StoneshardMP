function scr_globalmapFogInit()
{
    global.globalmapFogGrid = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    global.globalmapFogTilesGrid = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    
    if (global.is_load_game)
    {
        var _charIndex = 1;
        var _discoveredArray = [];
        var _discoveredArrayLength = 0;
        
        for (var _i = 0; _i < global.worldWidth; _i++)
        {
            for (var _j = 0; _j < global.worldHeight; _j++)
            {
                var _discovered = real(string_char_at(global.globalmapFogString, _charIndex));
                ds_grid_set(global.globalmapFogGrid, _i, _j, _discovered);
                ds_grid_set(global.globalmapFogTilesGrid, _i, _j, 0);
                
                if (_discovered)
                    array_push(_discoveredArray, _i, _j);
                
                _charIndex++;
            }
        }
        
        _discoveredArrayLength = array_length(_discoveredArray);
        
        for (var _i = 0; _i < _discoveredArrayLength; _i += 2)
            scr_globalmapTilemapUpdate(global.globalmapFogTilesGrid, _discoveredArray[_i], _discoveredArray[_i + 1]);
    }
    else
    {
        for (var _i = 0; _i < global.worldWidth; _i++)
        {
            for (var _j = 0; _j < global.worldHeight; _j++)
            {
                ds_grid_set(global.globalmapFogGrid, _i, _j, 0);
                ds_grid_set(global.globalmapFogTilesGrid, _i, _j, 0);
            }
        }
    }
}
