global.ds_map_clone_tracker_string = "";
global.ds_map_clone_tracker_count_fails = 0;
global.ds_map_clone_tracker_count_fails_all = 0;
global.ds_map_clone_tracker_count_resets = 0;
global.json_decode_count = 0;
global.json_decode_count_fails = 0;

function ds_map_clone(arg0)
{
    return __dsDebuggerJsonDecode(json_encode(arg0));
}

function ds_map_clone_get_callstack()
{
    var _callstackArray = debug_get_callstack();
    var _callstackArrayLength = array_length(_callstackArray);
    var _callstack = "";
    
    for (var _i = 1; _i < (_callstackArrayLength - 1); _i++)
    {
        var _call = string_trim(string(_callstackArray[_i]));
        
        if (_callstack != "")
            _callstack += "\n";
        
        if (string_starts_with(_call, "gml_Object_") || string_starts_with(_call, "gml_Script_"))
            _call = string_delete(_call, 1, 11);
        
        _callstack += _call;
    }
    
    var _instanceof = string(instanceof(self));
    
    if (_instanceof == "instance")
        _callstack = object_get_name(object_index) + "[" + string(id) + "]: " + "\n" + _callstack;
    else
        _callstack = _instanceof + ": " + "\n" + _callstack;
    
    return _callstack;
}

function ds_map_clone_protection(arg0)
{
    var _cloneMap = __dsDebuggerMapCreate();
    
    if (__is_undefined(arg0) || !ds_exists(arg0, ds_type_map))
    {
        ds_map_add(_cloneMap, string(arg0), "UNDEFINED / DESTROYED MAP");
        return _cloneMap;
    }
    
    var _mapKeysArray = ds_map_keys_to_array(arg0);
    var _mapKeysArrayLength = array_length(_mapKeysArray);
    
    for (var _i = 0; _i < _mapKeysArrayLength; _i++)
    {
        var _key = _mapKeysArray[_i];
        var _value = ds_map_find_value(arg0, _key);
        
        if (ds_map_is_list(arg0, _key))
        {
            ds_map_add_list(_cloneMap, _key, ds_list_clone_protection(_value));
        }
        else if (ds_map_is_map(arg0, _key))
        {
            ds_map_add_map(_cloneMap, _key, ds_map_clone_protection(_value));
        }
        else if (is_array(_value))
        {
            ds_map_add_list(_cloneMap, _key, scr_array_copy_to_list(_value));
            ds_map_add(_cloneMap, _key + "_was_array", ":(");
        }
        else
        {
            ds_map_add(_cloneMap, _key, _value);
        }
    }
    
    return _cloneMap;
}

function ds_list_clone_protection(arg0)
{
    var _cloneList = __dsDebuggerListCreate();
    
    if (__is_undefined(arg0) || !ds_exists(arg0, ds_type_list))
    {
        ds_list_add(_cloneList, string(arg0) + " UNDEFINED / DESTROYED LIST");
        return _cloneList;
    }
    
    var _listSize = ds_list_size(arg0);
    
    for (var _i = 0; _i < _listSize; _i++)
    {
        var _value = ds_list_find_value(arg0, _i);
        
        if (ds_list_is_list(arg0, _i))
        {
            ds_list_add(_cloneList, ds_list_clone_protection(_value));
            ds_list_mark_as_list(_cloneList, ds_list_size(_cloneList) - 1);
        }
        else if (ds_list_is_map(arg0, _i))
        {
            ds_list_add(_cloneList, ds_map_clone_protection(_value));
            ds_list_mark_as_map(_cloneList, ds_list_size(_cloneList) - 1);
        }
        else if (is_array(_value))
        {
            ds_list_add(_cloneList, scr_array_copy_to_list(_value));
            ds_list_mark_as_list(_cloneList, ds_list_size(_cloneList) - 1);
        }
        else
        {
            ds_list_add(_cloneList, _value);
        }
    }
    
    return _cloneList;
}
