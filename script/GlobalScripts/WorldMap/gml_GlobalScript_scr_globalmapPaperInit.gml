function scr_globalmapPaperInit()
{
    global.globalmapPaperRegionsMap = __dsDebuggerMapCreate();
    var _layersArray = layer_get_all();
    var _layersArrayLength = array_length(_layersArray);
    var _paperLayersArray = [];
    var _paperLayersArrayLength = 0;
    
    for (var _i = 0; _i < _layersArrayLength; _i++)
    {
        var _layerID = _layersArray[_i];
        var _layerName = layer_get_name(_layerID);
        
        if (string_starts_with(_layerName, "map_"))
        {
            ds_map_set(global.globalmapPaperRegionsMap, _layerName, []);
            array_push(_paperLayersArray, layer_tilemap_get_id(_layerID), _layerName);
        }
    }
    
    _paperLayersArrayLength = array_length(_paperLayersArray);
    var _offsetX = global.border_tl_paper.x;
    var _offsetY = global.border_tl_paper.y;
    var _worldWidth = global.worldWidth;
    var _worldHeight = global.worldHeight;
    
    for (var _i = 0; _i < _worldWidth; _i++)
    {
        for (var _j = 0; _j < _worldHeight; _j++)
        {
            for (var _k = 0; _k < _paperLayersArrayLength; _k += 2)
            {
                var _layerTilemap = _paperLayersArray[_k];
                var _layerName = _paperLayersArray[_k + 1];
                
                if (tilemap_get(_layerTilemap, _i + _offsetX, _j + _offsetY) != 0)
                    array_push(ds_map_find_value(global.globalmapPaperRegionsMap, _layerName), _i, _j);
            }
        }
    }
    
    global.globalmapPaperGrid = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    global.globalmapPaperTilesGrid = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    
    if (global.is_load_game && global.globalmapPaperString != "N/A")
    {
        var _charIndex = 1;
        var _discoveredArray = [];
        var _discoveredArrayLength = 0;
        
        for (var _i = 0; _i < global.worldWidth; _i++)
        {
            for (var _j = 0; _j < global.worldHeight; _j++)
            {
                var _discovered = real(string_char_at(global.globalmapPaperString, _charIndex));
                ds_grid_set(global.globalmapPaperGrid, _i, _j, _discovered);
                ds_grid_set(global.globalmapPaperTilesGrid, _i, _j, 0);
                
                if (_discovered)
                    array_push(_discoveredArray, _i, _j);
                
                _charIndex++;
            }
        }
        
        _discoveredArrayLength = array_length(_discoveredArray);
        
        for (var _i = 0; _i < _discoveredArrayLength; _i += 2)
            scr_globalmapTilemapUpdate(global.globalmapPaperTilesGrid, _discoveredArray[_i], _discoveredArray[_i + 1]);
    }
    else
    {
        for (var _i = 0; _i < global.worldWidth; _i++)
        {
            for (var _j = 0; _j < global.worldHeight; _j++)
            {
                ds_grid_set(global.globalmapPaperGrid, _i, _j, 0);
                ds_grid_set(global.globalmapPaperTilesGrid, _i, _j, 0);
            }
        }
    }
}
