function scr_globalmapFogUpdate(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_globalmapFogUpdate"))
    {
        if (global.__smh_scr_globalmapFogUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globalmapFogUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = true;
    
    var _tilesArray = [];
    
    if (!(0 || global.playerGridX == -4))
    {
        var _fogUpdate = false;
        
        if (scr_globalmapFogGet(arg0, arg1) == 0)
        {
            ds_grid_set(global.globalmapFogGrid, arg0, arg1, 1);
            array_push(_tilesArray, arg0, arg1);
            scr_globalmapMountainsUpdate(arg0, arg1);
            scr_glmap_caravanAstarGridUpdate(arg0, arg1);
            scr_globalmapTilemapUpdate(global.globalmapFogTilesGrid, arg0, arg1);
            _fogUpdate = true;
        }
        
        if (_fogUpdate)
        {
            for (var _directionX = -1; _directionX <= 1; _directionX++)
            {
                for (var _directionY = -1; _directionY <= 1; _directionY++)
                {
                    var _x = arg0 + _directionX;
                    var _y = arg1 + _directionY;
                    
                    if (scr_globalmapFogGet(_x, _y) == 0 && ds_grid_get_ext(global.globalmapFogTilesGrid, _x, _y) == 15)
                    {
                        ds_grid_set(global.globalmapFogGrid, _x, _y, 1);
                        array_push(_tilesArray, _x, _y);
                        scr_globalmapMountainsUpdate(_x, _y);
                        scr_glmap_caravanAstarGridUpdate(_x, _y);
                    }
                }
            }
            
            scr_globalmapCacheRemove("cache_fog", arg0 - 1, arg1 - 1, arg0 + 1, arg1 + 1);
        }
        
        if (arg2)
        {
            var _tilesPOIArray = scr_globalmapMarkPOI(arg0, arg1, 1);
            var _tilesPOIArrayLength = array_length(_tilesPOIArray);
            
            for (var _i = 0; _i < _tilesPOIArrayLength; _i += 2)
            {
                var _x = _tilesPOIArray[_i];
                var _y = _tilesPOIArray[_i + 1];
                array_push(_tilesArray, _x, _y);
            }
        }
    }
    
    return _tilesArray;
}
