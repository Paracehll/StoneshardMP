function scr_locationRoomEntityRemoveKeys(arg0, arg1, arg2)
{
    var _keysArrayLength = array_length(arg2);
    var _entityDataTagList = ds_map_find_value_ext(arg0, arg1, -1);
    
    if (_entityDataTagList != -1)
    {
        var _entityDataTagListSize = ds_list_size(_entityDataTagList);
        
        for (var _i = 0; _i < _entityDataTagListSize; _i++)
        {
            var _entityMap = ds_list_find_value(_entityDataTagList, _i);
            
            for (var _j = 0; _j < _keysArrayLength; _j++)
            {
                var _key = arg2[_j];
                var _value = ds_map_find_value(_entityMap, _key);
                
                if (!__is_undefined(_key))
                {
                    if (ds_map_is_list(_entityMap, _key))
                        _value = __dsDebuggerListDestroy(_value);
                    else if (ds_map_is_map(_entityMap, _key))
                        _value = __dsDebuggerMapDestroy(_value);
                    
                    ds_map_delete(_entityMap, _key);
                }
            }
        }
    }
}
