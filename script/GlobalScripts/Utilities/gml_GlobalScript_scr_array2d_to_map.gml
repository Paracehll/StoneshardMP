function scr_array2d_to_map(arg0, arg1, arg2 = -4)
{
    var _size1 = array_length(arg0);
    var _size2 = array_length(arg0[0]);
    var _convert_to_real = arg2 != -4;
    
    for (var i = 0; i < _size1; i++)
    {
        var _idName = arg0[i][0];
        
        if (_idName != "" && _idName != "id")
        {
            var _attributeMap = __dsDebuggerMapCreate();
            
            for (var j = 1; j < _size2; j++)
            {
                var _attributeName = arg0[0][j];
                var _attributeValue = arg0[i][j];
                
                if (i > 0 && _convert_to_real && ds_list_find_index(arg2, _attributeName) < 0)
                    _attributeValue = scr_real_lite(_attributeValue);
                
                ds_map_set(_attributeMap, _attributeName, _attributeValue);
            }
            
            ds_map_add_map(arg1, _idName, _attributeMap);
        }
    }
}

function scr_table_array_filter(arg0)
{
    var _arrayLength = array_length_2d(arg0, 0);
    var _arrayHeight = array_height_2d(arg0);
    var _count = 0;
    var _new_array = [];
    
    for (var _i = 0; _i < _arrayHeight; _i++)
    {
        var _consumID = arg0[_i][0];
        
        if (is_string(_consumID) && _consumID != "" && string_count("/", _consumID) == 0)
        {
            for (var _j = 0; _j < _arrayLength; _j++)
                _new_array[_i - _count][_j] = arg0[_i][_j];
        }
        else
        {
            _count++;
        }
    }
    
    return _new_array;
}
