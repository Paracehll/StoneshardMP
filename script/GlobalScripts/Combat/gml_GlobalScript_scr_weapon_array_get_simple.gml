function scr_weapon_array_get_simple(arg0, arg1 = undefined, arg2 = undefined)
{
    if (__is_undefined(arg1))
        arg1 = idName;
    
    var _data = ds_map_find_value(global.weapons_stat, arg1);
    
    if (!__is_undefined(_data))
    {
        var _value = ds_map_find_value(_data, arg0);
        
        if (!__is_undefined(_value))
            return _value;
    }
    
    return arg2;
}
