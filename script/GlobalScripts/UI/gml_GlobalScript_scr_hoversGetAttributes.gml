function scr_hoversGetAttributes(arg0, arg1, arg2 = -4)
{
    var _ordersListSize = ds_list_size(arg1);
    var _array = [];
    
    for (var _i = 0; _i < _ordersListSize; _i++)
    {
        var _partArray = scr_hoversGetAttributesPart(arg0, ds_list_find_value(arg1, _i), arg2);
        
        if (array_length(_partArray) > 0)
            array_push(_array, _partArray);
    }
    
    return _array;
}
