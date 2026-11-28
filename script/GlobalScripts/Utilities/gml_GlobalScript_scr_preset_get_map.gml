function scr_preset_get_map(arg0, arg1)
{
    var _presetNameLower = string_lower(arg0);
    var _presetKeysArray = ds_map_keys_to_array(arg1);
    var _presetKeysArrayLength = array_length(_presetKeysArray);
    var _presetMap = -1;
    
    if (ds_map_exists(arg1, arg0))
        return ds_map_find_value(arg1, arg0);
    
    for (var _i = 0; _i < _presetKeysArrayLength; _i++)
    {
        var _presetKey = _presetKeysArray[_i];
        
        if (_presetKey == arg0 || string_lower(_presetKey) == _presetNameLower)
        {
            _presetMap = ds_map_find_value(arg1, _presetKey);
            break;
        }
    }
    
    if (_presetMap == -1)
        show_error_message("PRESET MAP ERROR", "Preset with name (original and lowercase) \"" + arg0 + "\" not found!");
    
    return _presetMap;
}
