function ds_list_find_value_ext(arg0, arg1, arg2 = undefined)
{
    var _value = arg2;
    
    if (arg1 > -1 && arg1 < ds_list_size(arg0))
        _value = ds_list_find_value(arg0, arg1);
    
    return _value;
}
