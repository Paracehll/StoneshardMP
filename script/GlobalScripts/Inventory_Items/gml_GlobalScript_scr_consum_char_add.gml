function scr_consum_char_add(arg0, arg1, arg2 = 0, arg3 = true)
{
    var _full_name;
    
    if (arg1 >= 0)
        _full_name = arg0 + " +" + string(arg1) + scr_atr_percent(arg0);
    else
        _full_name = arg0 + " " + string(arg1) + scr_atr_percent(arg0);
    
    for (var i = 0; i < arg2; i++)
    {
        if (ds_map_find_value(data, "Char" + string(i)) == _full_name)
            return arg2;
    }
    
    ds_map_add(data, "Char" + string(arg2), _full_name);
    ds_map_add(data, arg0, arg1);
    var _value;
    
    if (arg3)
    {
        _value = ds_map_find_value(data, "Effects_Duration");
        
        if (__is_undefined(_value) || _value == 0)
        {
            _value = 120;
            ds_map_replace(data, "Effects_Duration", _value);
        }
    }
    
    if (arg0 == "Food_Effects_Duration")
    {
        ds_map_set(data, "Effects_Duration", _value * 2);
    }
    else if (arg0 == "Spoiling_Duration")
    {
        _value = ds_map_find_value(data, "Fresh");
        
        if (!__is_undefined(_value))
            ds_map_set(data, "Fresh", _value * 2);
    }
    
    return arg2 + 1;
}
