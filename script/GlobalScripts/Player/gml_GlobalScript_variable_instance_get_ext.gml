function variable_instance_get_ext(arg0, arg1, arg2 = undefined)
{
    var _value = arg2;
    
    with (arg0)
    {
        if (variable_instance_exists(arg0, arg1))
            _value = variable_instance_get(arg0, arg1);
    }
    
    return _value;
}
