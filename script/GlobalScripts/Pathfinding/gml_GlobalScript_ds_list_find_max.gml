function ds_list_find_max(arg0, arg1 = undefined)
{
    var _listSize = ds_list_size(arg0);
    
    if (_listSize == 0)
        return arg1;
    
    var _value = ds_list_find_value(arg0, 0);
    
    for (var _i = 1; _i < _listSize; _i++)
    {
        var _targetValue = ds_list_find_value(arg0, _i);
        
        if (is_real(_targetValue) && _value < _targetValue)
            _value = _targetValue;
    }
    
    return _value;
}
