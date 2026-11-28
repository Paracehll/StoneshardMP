function scr_injuryChange(arg0, arg1, arg2, arg3 = -4)
{
    if (!object_is_ancestor(arg0.object_index, o_unit))
        return 0;
    
    if (arg1 == "")
        return 0;
    
    var _state = 0;
    var _old_value = ds_map_find_value(arg0.Body_Parts_map, arg1);
    var _new_value = clamp(_old_value + arg2, 0, arg0.injury_point);
    ds_map_replace(arg0.Body_Parts_map, arg1, _new_value);
    
    if (_new_value <= 0)
        _state = 3;
    else if (_new_value <= 25)
        _state = 2;
    else if (_new_value <= 50)
        _state = 1;
    
    var _change = arg2 != 0;
    
    if (arg3 != -4)
        _change = arg3;
    
    if (_change && _state > 0)
    {
        var _wound = __asset_get_index("o_db_inj_" + arg1 + string(_state));
        
        for (var i = 1; i <= 3; i++)
        {
            var _injury_name = "o_db_inj_" + arg1 + string(i);
            var _injury = __asset_get_index(_injury_name);
            var _stabil_injuty = __asset_get_index(_injury_name + "_stabil");
            var _inst = scr_instance_exists_in_list(_injury, arg0.buffs);
            var _stabil_inst = scr_instance_exists_in_list(_stabil_injuty, arg0.buffs);
            
            if (_inst)
            {
                if (_inst.object_index != _wound)
                {
                    if (_inst.form < _state)
                    {
                        with (_inst)
                            instance_destroy();
                    }
                    else
                    {
                        _wound = _inst.object_index;
                    }
                }
            }
            
            with (_stabil_inst)
                instance_destroy();
        }
        
        if (!scr_instance_exists_in_list(_wound, arg0.buffs))
        {
            if (scr_effect_create(_wound, 0, arg0, arg0))
            {
                with (arg0)
                {
                    if (flying_sprite != -1)
                    {
                        if (ds_map_find_value(Body_Parts_map, "rhand") <= 50 || ds_map_find_value(Body_Parts_map, "lhand") <= 50)
                            scr_enemy_toggle_flight(false);
                    }
                    
                    is_take_injury = true;
                }
                
                scr_skill_call_passive(6647);
                
                if (is_player())
                {
                    scr_characterStatsUpdateAdd("injury", 1);
                    
                    if (_state == 3)
                        scr_characterStatsUpdateAdd("injurySevere", 1);
                }
                else if (is_player(arg0))
                {
                    scr_characterStatsUpdateAdd("injuryReceived", 1);
                    
                    if (_state == 3)
                        scr_characterStatsUpdateAdd("injurySevereReceived", 1);
                }
            }
            
            return true;
        }
    }
    
    return false;
}
