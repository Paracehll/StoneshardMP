function detailed_items_get_potion_info(arg0)
{
    var _item = arg0;
    
    if (!instance_exists(_item))
        return "";
    
    var _data = -4;
    
    with (_item)
    {
        if (variable_instance_exists(id, "data") && ds_exists(data, ds_type_map))
            _data = data;
    }
    
    if (_data == -4)
        return "";
    
    var _atrdlist = ds_map_find_value(_data, "atrdlist");
    
    if (__is_undefined(_atrdlist) || !ds_exists(_atrdlist, ds_type_list))
        return "";
    
    var _size = ds_list_size(_atrdlist);
    
    if (_size <= 0)
        return "";
    
    var _goodCount = 0;
    
    for (var _i = 0; _i < _size; _i++)
    {
        var _s = ds_list_find_value(_atrdlist, _i);
        
        if (is_real(_s))
            _s = script_get_name(_s);
        
        if (string_count("good", _s) > 0)
            _goodCount++;
    }
    
    var _tier = 3;
    
    if (_size == _goodCount)
        _tier = 1;
    else if (_size >= 2 && _goodCount >= (_size / 2))
        _tier = 2;
    
    var _result = "";
    var _duration = ds_map_find_value_ext(_data, "Effects_Duration", 0);
    
    if (_duration > 0)
        _result += (gml_Script_detailed_items_text("potion_duration") + ": " + string(_duration) + " " + gml_Script_detailed_items_text("turns") + "\n");
    
    for (var _j = 0; _j < _size; _j++)
    {
        var _scriptName = ds_list_find_value(_atrdlist, _j);
        
        if (is_real(_scriptName))
            _scriptName = script_get_name(_scriptName);
        
        var _detail = gml_Script_detailed_items_get_pt_effect_text(_scriptName, _tier);
        
        if (_detail != "")
        {
            if (_result != "" && string_char_at(_result, string_length(_result)) != "\n")
                _result += "\n";
            
            _result += _detail;
        }
    }
    
    return _result;
}
