function scr_globalmapPaperUpdateArray(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_globalmapPaperUpdateArray"))
    {
        if (global.__smh_scr_globalmapPaperUpdateArray)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globalmapPaperUpdateArray", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = true;
    
    if (!(0 || global.playerGridX == -4))
    {
        var _paperUpdate = false;
        var _tilesArrayLength = array_length(arg0);
        var _tilesOpenArray = [];
        var _tilesNewArray = [];
        
        for (var _i = 0; _i < _tilesArrayLength; _i += 2)
        {
            var _globalX = arg0[_i];
            var _globalY = arg0[_i + 1];
            
            if (scr_globalmapPaperGet(_globalX, _globalY) == 0)
            {
                ds_grid_set(global.globalmapPaperGrid, _globalX, _globalY, 1);
                array_push(_tilesOpenArray, _globalX, _globalY);
                scr_glmap_caravanAstarGridUpdate(_globalX, _globalY);
                _paperUpdate = true;
            }
        }
        
        if (_paperUpdate)
        {
            var _tilesOpenArrayLength = array_length(_tilesOpenArray);
            
            for (var _i = 0; _i < _tilesOpenArrayLength; _i += 2)
            {
                var _globalX = _tilesOpenArray[_i];
                var _globalY = _tilesOpenArray[_i + 1];
                
                for (var _directionX = -1; _directionX <= 1; _directionX++)
                {
                    for (var _directionY = -1; _directionY <= 1; _directionY++)
                    {
                        var _x = _globalX + _directionX;
                        var _y = _globalY + _directionY;
                        
                        if (ds_grid_get_ext(global.globalmapPaperTilesGrid, _x, _y) == 0)
                        {
                            array_push(_tilesNewArray, _x, _y);
                            scr_glmap_caravanAstarGridUpdate(_x, _y);
                        }
                    }
                }
            }
            
            for (var _i = 0; _i < _tilesOpenArrayLength; _i += 2)
            {
                var _globalX = _tilesOpenArray[_i];
                var _globalY = _tilesOpenArray[_i + 1];
                scr_globalmapTilemapUpdate(global.globalmapPaperTilesGrid, _globalX, _globalY);
            }
        }
        
        var _bordersArray = scr_globalmapPaperArrayGetBorders(arg0);
        
        if (arg1)
        {
            var _centerArray = scr_globalmapPaperArrayGetCenter(arg0, _bordersArray);
            global.glmapGridX = _centerArray[0];
            global.glmapGridY = _centerArray[1];
            global.glmapScale = 1;
            event_perform_object(o_gui_button_map, ev_other, ev_user0);
        }
        
        if (_paperUpdate)
        {
            scr_globalmapCacheRemove("cache_paperMask", _bordersArray[0], _bordersArray[1], _bordersArray[2], _bordersArray[3]);
            scr_globalmapPaperRedraw(_tilesNewArray, _bordersArray);
        }
    }
}
