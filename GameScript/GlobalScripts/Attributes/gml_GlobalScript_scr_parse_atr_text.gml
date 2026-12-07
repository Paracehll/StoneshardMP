function scr_parse_atr_text(arg0, arg1)
{
    if (string_pos("/*", arg1) == 0)
        return arg1;
    
    var _keysArray = ds_map_keys_to_array(arg0);
    var _keysArrayLength = array_length(_keysArray);
    
    for (var _i = 0; _i < _keysArrayLength; _i++)
    {
        var _key = _keysArray[_i];
        var _value = ds_map_find_value(arg0, _key);
        var _valueString = is_string(_value) ? _value : scr_hoversGetAttributeValueString(_key, _value, false, false);
        arg1 = string_replace_all(arg1, "/*" + _key + "*/", _valueString);
    }
    
    return arg1;
}
