function scr_weapon_array_get(arg0, arg1 = 0)
{
    var _attributeValue = scr_weapon_array_get_simple(arg0);
    
    if (__is_undefined(_attributeValue))
    {
        ds_map_delete(data, arg0);
        return -4;
    }
    
    if (abs(_attributeValue) > arg1)
    {
        var _val = _attributeValue;
        ds_map_replace(data, arg0, _val);
        return _val;
    }
    else
    {
        ds_map_delete(data, arg0);
    }
    
    return -4;
}
