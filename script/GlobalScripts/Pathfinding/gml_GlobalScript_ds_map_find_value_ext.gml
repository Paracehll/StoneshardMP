function ds_map_find_value_ext(arg0, arg1, arg2 = undefined)
{
    var _value = ds_map_find_value(arg0, arg1);
    
    if (__is_undefined(_value))
        _value = arg2;
    
    return _value;
}
