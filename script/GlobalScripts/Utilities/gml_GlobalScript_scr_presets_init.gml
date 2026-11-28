function scr_presets_init(arg0, arg1)
{
    var _timer1 = get_timer();
    var _presetsMap = script_execute(arg0);
    var _presetsKeysArray = ds_map_keys_to_array(_presetsMap);
    var _presetsKeysArrayLength = array_length(_presetsKeysArray);
    
    for (var _i = 0; _i < _presetsKeysArrayLength; _i++)
    {
        var _presetKey = _presetsKeysArray[_i];
        var _roomKey = ds_map_find_value_ext(arg1, string_lower(_presetKey), "N/A");
        
        if (_roomKey != "N/A" && _presetKey != _roomKey)
        {
            var _presetMap = ds_map_find_value(_presetsMap, _presetKey);
            ds_map_delete(_presetsMap, _presetKey);
            ds_map_add_map(_presetsMap, _roomKey, _presetMap);
        }
    }
    
    __show_debug_message(script_get_name(arg0) + " | Parsing presets map time elapsed: " + string(get_timer() - _timer1));
    return _presetsMap;
}
