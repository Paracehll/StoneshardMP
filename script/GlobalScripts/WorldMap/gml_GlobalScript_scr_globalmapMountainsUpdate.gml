function scr_globalmapMountainsUpdate(arg0, arg1)
{
    var _tileTag = scr_globalmapMountainsTileGenerateTag(arg0, arg1);
    var _mountainsKeysArray = ds_map_keys_to_array(global.globalmapMountainsMap);
    var _mountainsKeysArrayLength = array_length(_mountainsKeysArray);
    
    for (var _i = 0; _i < _mountainsKeysArrayLength; _i++)
    {
        var _mountainKey = _mountainsKeysArray[_i];
        
        if (ds_list_find_index(global.globalmapMountainsList, _mountainKey) == -1)
        {
            var _mountainDataMap = ds_map_find_value(global.globalmapMountainsMap, _mountainKey);
            
            if (string_count(_tileTag, ds_map_find_value(_mountainDataMap, "tilesCheckString")) > 0)
            {
                var _tilesCheckArray = ds_map_find_value(_mountainDataMap, "tilesCheckArray");
                var _tilesCheckArrayLength = array_length(_tilesCheckArray);
                var _tilesCheckAreOpen = true;
                
                for (var _j = 0; _j < _tilesCheckArrayLength; _j += 2)
                {
                    if (scr_globalmapFogGet(_tilesCheckArray[_j], _tilesCheckArray[_j + 1]) != 1)
                    {
                        _tilesCheckAreOpen = false;
                        break;
                    }
                }
                
                if (_tilesCheckAreOpen)
                {
                    var _tilesArray = ds_map_find_value(_mountainDataMap, "tilesArray");
                    var _tilesArrayLength = array_length(_tilesArray);
                    
                    for (var _j = 0; _j < _tilesArrayLength; _j += 2)
                        scr_globalmapFogUpdate(_tilesArray[_j], _tilesArray[_j + 1], false);
                    
                    ds_list_add(global.globalmapMountainsList, _mountainKey);
                }
            }
        }
    }
}
