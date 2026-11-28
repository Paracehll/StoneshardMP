function scr_globalmapCacheRemove(arg0, arg1 = 0, arg2 = 0, arg3 = global.worldWidth, arg4 = global.worldHeight)
{
    var _cacheKeysArray = ds_map_keys_to_array(global.globalmapCacheMap);
    var _cacheKeysArrayLength = array_length(_cacheKeysArray);
    var _gridString = string(arg1) + "," + string(arg2) + "-" + string(arg3) + "," + string(arg4);
    
    for (var _i = 0; _i < _cacheKeysArrayLength; _i++)
    {
        var _cacheKey = _cacheKeysArray[_i];
        
        if (string_count(arg0, _cacheKey) > 0)
        {
            var _cacheData = ds_map_find_value(global.globalmapCacheMap, _cacheKey);
            var _cacheStartGridX = _cacheData[3];
            var _cacheStartGridY = _cacheData[4];
            var _cacheEndGridX = _cacheData[5];
            var _cacheEndGridY = _cacheData[6];
            
            if (rectangle_in_rectangle(_cacheStartGridX, _cacheStartGridY, _cacheEndGridX, _cacheEndGridY, arg1, arg2, arg3, arg4) > 0)
            {
                var _cacheImage = _cacheData[1];
                var _cacheImageType = _cacheData[2];
                
                switch (_cacheImageType)
                {
                    case 0:
                        if (surface_exists(_cacheImage))
                            surface_free(_cacheImage);
                        
                        break;
                    
                    case 1:
                        if (sprite_exists(_cacheImage))
                            sprite_delete(_cacheImage);
                        
                        break;
                }
                
                __show_debug_message("[GLOBALMAP CACHE] REMOVE " + string(_cacheData) + " | " + string(_gridString));
                ds_map_delete(global.globalmapCacheMap, _cacheKey);
            }
        }
    }
}
