function scr_glmap_removeLocation(arg0, arg1)
{
    var _tag = string(arg0) + "_" + string(arg1);
    var _data = ds_map_find_value_ext(global.locationMap, _tag, -1);
    
    if (_data != -1)
    {
        with (_data)
        {
            if (ds_map_exists(global.locationMap, _tag))
                ds_map_delete(global.locationMap, _tag);
            
            if (ds_map_exists(global.locationMapName, name))
                ds_map_delete(global.locationMapName, name);
            
            var _iterableArray = [global.locationMapType, type, global.locationMapSubtype, subtype, global.locationMapClass, class];
            var _iterableArrayLength = 6;
            
            for (var _i = 0; _i < _iterableArrayLength; _i += 2)
            {
                var _map = _iterableArray[_i];
                var _key = _iterableArray[_i + 1];
                
                if (!ds_map_exists(_map, _key))
                    continue;
                
                var _array = ds_map_find_value(_map, _key);
                var _arrayLength = array_length(_array);
                
                for (var _j = 0; _j < _arrayLength; _j++)
                {
                    var _locationData = _array[_j];
                    
                    if (_locationData.x == arg0 && _locationData.y == arg1)
                    {
                        array_delete(_array, _j, 1);
                        _arrayLength--;
                        
                        if (_arrayLength == 0)
                            ds_map_delete(_map, _key);
                        
                        break;
                    }
                }
            }
        }
        
        _data = undefined;
    }
}
