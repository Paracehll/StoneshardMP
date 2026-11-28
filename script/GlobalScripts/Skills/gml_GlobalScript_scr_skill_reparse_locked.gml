function scr_skill_reparse_locked()
{
    if (variable_global_exists("__smh_scr_skill_reparse_locked"))
    {
        if (global.__smh_scr_skill_reparse_locked)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_skill_reparse_locked", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (is_enemy_skill || !is_lock)
        return "N/A";
    
    var _text = ds_list_find_value(global.skill_info_text, 14);
    var _space = scr_actionsLogGetSpace();
    var _commaEnum = scr_actionsLogGetSymbol("commaEnum");
    
    if (level_left > 0)
        _text += (_commaEnum + _space + scr_colorTextStringPlaceholdersReplace(ds_list_find_value(global.skill_info_text, 23), ["~sy~" + string(level_to_open) + "~/~"]));
    
    if (attributes_left > 0)
    {
        var _attributesArray = attributes_names_to_open;
        var _attributesArrayLength = array_length(_attributesArray);
        var _pointsText = "~sy~" + string(attributes_left) + "~/~" + _space + scr_pluralFormChoose(attributes_left, ds_list_find_value(global.other_hover, 67));
        _text += (_space + scr_colorTextStringPlaceholdersReplace(ds_list_find_value(global.skill_info_text, 19), [_pointsText]));
        
        for (var _i = 0; _i < _attributesArrayLength; _i++)
        {
            if (_i != 0)
                _text += _commaEnum;
            
            _text += (_space + "~sy~" + ds_map_find_value_ext(global.attribute, _attributesArray[_i], "N/A") + "~/~");
        }
    }
    
    return _text;
}
