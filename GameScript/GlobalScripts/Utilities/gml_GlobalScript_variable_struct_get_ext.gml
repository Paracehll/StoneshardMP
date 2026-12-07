function variable_struct_get_ext(arg0, arg1, arg2 = undefined)
{
    var _value = arg2;
    
    if (variable_struct_exists(arg0, arg1))
        _value = variable_struct_get(arg0, arg1);
    
    return _value;
}
