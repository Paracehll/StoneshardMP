function scr_hoversGetAttributesPart(arg0, arg1, arg2 = -4)
{
    var _array = [];
    var _arrayLength = 0;
    var _orderListSize = ds_list_size(arg1);
    
    for (var _i = 0; _i < _orderListSize; _i++)
    {
        var _key = ds_list_find_value(arg1, _i);
        var _value = string_to_real(ds_map_find_value(arg0, _key), undefined);
        
        if (!__is_undefined(_value))
            array_push(_array, _key, _value);
    }
    
    _arrayLength = array_length(_array);
    
    if (_arrayLength > 0)
    {
        if (is_array(arg2))
        {
            var _removeArrayLength = array_length(arg2);
            
            for (_i = 0; _i < _removeArrayLength; _i++)
                _array = scr_hoversAttributesRemoveValues(_array, arg2[_i]);
        }
        
        var _i = 0;
        
        repeat (_arrayLength / 2)
        {
            if (scr_hoversGetAttributeValue(_array[_i], _array[_i + 1]) == 0)
                array_delete(_array, _i, 2);
            else
                _i += 2;
        }
    }
    
    return _array;
}
