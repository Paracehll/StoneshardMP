function scr_struct_copy(arg0)
{
    if (__is_undefined(arg0))
        return undefined;
    
    var _newCopy = {};
    var _keys = variable_struct_get_names(arg0);
    var i = array_length(_keys) - 1;
    
    while (i >= 0)
    {
        var _key = _keys[i];
        var _value = variable_struct_get(arg0, _key);
        variable_struct_get(arg0, _key);
        variable_struct_set(_newCopy, _key, _value);
        i--;
    }
    
    return _newCopy;
}
