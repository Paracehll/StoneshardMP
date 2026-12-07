function scr_hoversGetAttributeColor(arg0, arg1, arg2, arg3, arg4)
{
    var _attributeNegative = ds_map_find_value_ext(global.attribute_negative, arg0, false);
    
    if (arg1 > 0)
        return _attributeNegative ? arg3 : arg2;
    
    if (arg1 < 0)
        return _attributeNegative ? arg2 : arg3;
    
    return arg4;
}
