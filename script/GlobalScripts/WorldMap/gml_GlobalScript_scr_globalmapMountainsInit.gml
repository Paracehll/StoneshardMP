function scr_globalmapMountainsInit()
{
    global.globalmapMountainsMap = __dsDebuggerMapCreate();
    var _layersArray = layer_get_all();
    var _layersArrayLength = array_length(_layersArray);
    var _mountainsLayersArray = [];
    var _mountainsLayersArrayLength = 0;
    
    for (var _i = 0; _i < _layersArrayLength; _i++)
    {
        var _layerID = _layersArray[_i];
        var _layerName = layer_get_name(_layerID);
        
        if (string_starts_with(_layerName, "mountain_"))
        {
            var _mountainDataMap = __dsDebuggerMapCreate();
            ds_map_add(_mountainDataMap, "tilesArray", []);
            ds_map_add(_mountainDataMap, "tilesCheckArray", []);
            ds_map_add(_mountainDataMap, "tilesCheckString", "N/A");
            ds_map_add_map(global.globalmapMountainsMap, _layerName, _mountainDataMap);
            array_push(_mountainsLayersArray, layer_tilemap_get_id(_layerID), _layerName);
        }
    }
    
    _mountainsLayersArrayLength = array_length(_mountainsLayersArray);
    var _offsetX = global.border_tl_paper.x;
    var _offsetY = global.border_tl_paper.y;
    var _worldWidth = global.worldWidth;
    var _worldHeight = global.worldHeight;
    
    for (var _i = 0; _i < _worldWidth; _i++)
    {
        for (var _j = 0; _j < _worldHeight; _j++)
        {
            for (var _k = 0; _k < _mountainsLayersArrayLength; _k += 2)
            {
                if (!scr_globalmapIsBorder(_i, _j))
                {
                    var _layerTilemap = _mountainsLayersArray[_k];
                    var _layerName = _mountainsLayersArray[_k + 1];
                    
                    if (tilemap_get(_layerTilemap, _i + _offsetX, _j + _offsetY) != 0)
                    {
                        var _mountainDataMap = ds_map_find_value(global.globalmapMountainsMap, _layerName);
                        
                        if (scr_globaltile_get("Biome", _i, _j, "N/A") == "Mount")
                        {
                            array_push(ds_map_find_value(_mountainDataMap, "tilesArray"), _i, _j);
                        }
                        else
                        {
                            var _tilesCheckString = ds_map_find_value(_mountainDataMap, "tilesCheckString");
                            var _tileTag = scr_globalmapMountainsTileGenerateTag(_i, _j);
                            array_push(ds_map_find_value(_mountainDataMap, "tilesCheckArray"), _i, _j);
                            
                            if (_tilesCheckString == "N/A")
                                _tilesCheckString = _tileTag;
                            else
                                _tilesCheckString += string_delete(_tileTag, 1, 1);
                            
                            ds_map_set(_mountainDataMap, "tilesCheckString", _tilesCheckString);
                        }
                    }
                }
            }
        }
    }
    
    scr_globalmapMountainsCompatibility();
}
