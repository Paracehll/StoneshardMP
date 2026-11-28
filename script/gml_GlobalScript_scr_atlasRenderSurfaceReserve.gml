function scr_atlasRenderSurfaceReserve(arg0, arg1)
{
    var _surfaceIndex = -1;
    var _surfaceOffsetX = -1;
    var _surfaceOffsetY = -1;
    
    with (o_atlasRenderController)
    {
        var _listSize = ds_list_size(surfacesList);
        
        for (var _i = 0; _surfaceIndex == -1; _i++)
        {
            if (_i == _listSize)
            {
                scr_atlasRenderSurfaceCreate();
                _listSize++;
            }
            
            var _placesArray = ds_list_find_value(placesList, _i);
            var _placesArrayLength = array_length(_placesArray);
            
            for (var _p = 0; _p < _placesArrayLength; _p += 4)
            {
                var _placeWidth = _placesArray[_p];
                var _placeHeight = _placesArray[_p + 1];
                
                if (_placeWidth >= arg0 && _placeHeight >= arg0)
                {
                    var _placeX = _placesArray[_p + 2];
                    var _placeY = _placesArray[_p + 3];
                    var _placeIsNew = _placeX == 0 && _placeWidth == 2048;
                    _placeWidth -= arg0;
                    _placeHeight = _placeIsNew ? arg0 : _placeHeight;
                    
                    if (_placeWidth >= arg1)
                    {
                        array_set(_placesArray, _p, _placeWidth);
                        array_set(_placesArray, _p + 1, _placeHeight);
                        array_set(_placesArray, _p + 2, _placeX + arg0);
                        array_set(_placesArray, _p + 3, _placeY);
                    }
                    else
                    {
                        array_delete(_placesArray, _p, 4);
                    }
                    
                    if (_placeIsNew)
                    {
                        var _placeFreeHeight = 2048 - (_placeY + _placeHeight);
                        
                        if (_placeFreeHeight >= arg1)
                            array_push(_placesArray, 2048, _placeFreeHeight, 0, _placeY + _placeHeight);
                    }
                    
                    _surfaceIndex = _i;
                    _surfaceOffsetX = _placeX;
                    _surfaceOffsetY = _placeY;
                    ds_list_replace(placesList, _i, _placesArray);
                    break;
                }
            }
        }
    }
    
    return [_surfaceIndex, _surfaceOffsetX, _surfaceOffsetY];
}
