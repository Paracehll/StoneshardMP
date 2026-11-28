function array_get_ext(arg0, arg1, arg2 = -1)
{
    var _value = arg2;
    
    if (arg1 > -1 && arg1 < array_length(arg0))
        _value = arg0[arg1];
    
    return _value;
}
