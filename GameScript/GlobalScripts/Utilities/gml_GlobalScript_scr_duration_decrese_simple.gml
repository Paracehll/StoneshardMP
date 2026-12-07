function scr_duration_decrese_simple(arg0, arg1, arg2 = "")
{
    if (arg1 == -4)
        return 0;
    
    if (instance_exists(o_player))
    {
        with (arg1)
        {
            var _id = id;
            
            if (object_is_ancestor(object_index, o_inv_weapon_slot))
                _id = children;
            
            if (_id != -4)
            {
                with (_id)
                {
                    var _maxDuration = scr_inv_atr("MaxDuration");
                    var _previousDuration = scr_inv_atr("Duration");
                    
                    if (!__is_undefined(_maxDuration) && !__is_undefined(_previousDuration))
                    {
                        var _previousDurationPercent = _previousDuration / _maxDuration;
                        
                        if (scr_passive_skill_is_open(6433, 5376))
                        {
                            if (type == "sword")
                            {
                                if (arg2 == "block" || arg2 == "fumbleBlock" || arg2 == "critBlock")
                                    arg0 *= 0.5;
                                else if (arg2 == "hit")
                                    arg0 *= 0.75;
                            }
                        }
                        
                        if (scr_passive_skill_is_open(5429, 5376))
                        {
                            if (variable_instance_exists(id, "equipped_id"))
                            {
                                if (!instance_is(equipped_id, 4777))
                                    arg0 *= 0.97;
                            }
                        }
                        
                        arg0 *= o_player.Duration_Resistance;
                        var _min_duration = (object_index == o_inv_torch) ? 0 : 1;
                        ds_map_replace(data, "Duration", max(scr_inv_atr("Duration") - arg0, _min_duration));
                        var _duration = scr_inv_atr("Duration");
                        var _durationPercent = _duration / _maxDuration;
                        
                        if (_previousDurationPercent > 0.5 && _durationPercent <= 0.5)
                            scr_actionsLog("weaponBreakSoon", [scr_actionsLogGetName(id)]);
                        
                        if (_previousDurationPercent > 0.25 && _durationPercent <= 0.25)
                            scr_actionsLog("weaponBreak", [scr_actionsLogGetName(id)]);
                    }
                }
            }
        }
    }
}

function scr_duration_decrese_backpack(arg0, arg1 = 1)
{
    var _id_name = ds_map_find_value(arg0, "idName");
    var _duration = ds_map_find_value(arg0, "Duration");
    var _maxDuration = ds_map_find_value(arg0, "MaxDuration");
    var _key = (_duration > 0) ? "Duration" : "charge";
    var _value = ds_map_find_value(arg0, _key) - arg1;
    
    if (_key == "Duration")
    {
        var _previousDurationPercent = _duration / _maxDuration;
        var _durationPercent = _value / _maxDuration;
        var _name = "";
        
        with (o_inv_backpack)
        {
            _name = scr_actionsLogGetName(id, ds_map_find_value(global.consum_name, _id_name));
            break;
        }
        
        if (_previousDurationPercent > 0.5 && _durationPercent <= 0.5)
            scr_actionsLog("weaponBreakSoon", [_name]);
        
        if (_previousDurationPercent > 0.25 && _durationPercent <= 0.25)
            scr_actionsLog("weaponBreak", [_name]);
    }
    
    if (_value <= 0)
        scr_delete_item("o_inv_" + _id_name, true, arg0);
    else
        ds_map_set(arg0, _key, _value);
}
