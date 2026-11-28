function scr_hoversGetAttributeValue(arg0, arg1)
{
    var _decimals = ds_map_find_value_ext(global.attribute_decimals, arg0, -1);
    
    if (!__is_undefined(ds_map_find_value(global.attribute_percent_normalized, arg0)))
        arg1 *= 100;
    
    return (_decimals == -1) ? math_round(arg1) : math_precision(arg1, _decimals);
}
