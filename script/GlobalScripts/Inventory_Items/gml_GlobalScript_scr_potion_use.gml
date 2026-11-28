function scr_potion_use(arg0 = false, arg1 = target)
{
    var _targetName = scr_actionsLogGetName(arg1);
    var _potionName = scr_actionsLogGetName(id);
    
    if (!ds_map_find_value(data, "identified"))
    {
        ds_map_set(data, "identified", true);
        var _potionColorName = scr_actionsLogGetNameItem(id);
        var _potionIdentifyLog = scr_actionsLogGetPattern("potionIdentify");
        var _space = scr_actionsLogGetSpace();
        global.actionsLogBuffer = _space + scr_colorTextStringPlaceholdersReplace(_potionIdentifyLog, [_potionColorName], "$", true);
    }
    
    var _dur_coef = 1;
    var _is_player = is_player(arg1);
    
    if (arg0)
    {
        scr_actionsLog("throwPotion", [_targetName]);
        _dur_coef = 0.25;
    }
    else if (_is_player)
    {
        scr_actionsLog("useItem", [_targetName, log_text, _potionName]);
        scr_consum_use();
    }
    
    var _atrdlist = ds_map_find_value(data, "atrdlist");
    
    with (arg1)
    {
        var _size = ds_list_size(_atrdlist);
        
        for (var i = 0; i < _size; i++)
        {
            var _script = ds_list_find_value(_atrdlist, i);
            
            if (is_string(_script))
                _script = __asset_get_index(_script);
            
            if (script_exists(_script))
            {
                var _dmg = script_execute(_script, i + 1, _dur_coef);
                
                if (_dmg > 0)
                {
                    var _potionColorName = scr_actionsLogGetNameItem(other.id);
                    scr_simple_damage(id, _dmg);
                    scr_damage_info(id, _dmg, 0);
                    scr_actionsLog("lossHP", [_targetName, _dmg, _potionColorName]);
                }
            }
        }
        
        if (_is_player)
            audio_play_sound(snd_gui_drink_potion, 3, 0);
    }
}
