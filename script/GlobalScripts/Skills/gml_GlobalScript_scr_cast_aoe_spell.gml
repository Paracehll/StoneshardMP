function scr_cast_aoe_spell(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
{
    if (variable_global_exists("__smh_scr_cast_aoe_spell"))
    {
        if (global.__smh_scr_cast_aoe_spell)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_cast_aoe_spell", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = id;
    
    if (arg3 == undefined)
        arg3 = 0;
    
    if (arg4 == undefined)
        arg4 = x;
    
    if (arg5 == undefined)
        arg5 = y;
    
    if (arg8 == undefined)
        arg8 = false;
    
    if (arg9 == undefined)
        arg9 = false;
    
    var _is_enemy_ancestor = object_is_ancestor(object_index, o_enemy);
    
    if (!_is_enemy_ancestor)
    {
        if (object_is_ancestor(object_index, o_skill_ico))
        {
            scr_create_aoe(arg2, scr_get_value_Dmap(skill, "AOE_Len"), scr_get_value_Dmap(skill, "AOE_Width"), arg9, arg1);
            
            with (o_skill_aoe_zone)
            {
                if (main_owner == arg2)
                {
                    owner_target = arg1;
                    event_perform(ev_step, ev_step_normal);
                    is_execute = true;
                    visible = false;
                }
            }
        }
    }
    else
    {
        scr_create_aoe(id, scr_get_value_Dmap(skill, "AOE_Len"), scr_get_value_Dmap(skill, "AOE_Width"), arg9, target);
    }
    
    if (is_string(arg0))
        arg0 = __asset_get_index(arg0);
    
    with (instance_create_depth(arg4, arg5, 0, arg0))
    {
        target = arg1;
        owner = arg2;
        name = arg7;
        point = target;
        is_crit = arg8;
        damage = arg3;
        scr_set_startcast();
    }
    
    var _is_irrationality = false;
    var _is_shift = false;
    
    if (!_is_enemy_ancestor)
        _is_irrationality = instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10)));
    
    if (scr_get_value_Dmap(skill, "Target") == "Target Area")
    {
        with (o_skill_aoe_zone)
        {
            if (main_owner == arg2)
            {
                if (!is_player(main_owner))
                {
                    visible = false;
                    
                    if (is_line_pattern)
                        event_perform(ev_step, ev_step_normal);
                }
                else if (_is_irrationality)
                {
                    if (!_is_shift)
                    {
                        _is_shift = true;
                        
                        with (o_floor_target)
                        {
                            if (!other.is_moving)
                            {
                                x = o_player.x + choose(26, -26);
                                y = o_player.y + choose(26, -26);
                            }
                            else
                            {
                                x += choose(26, 52, -26, -52);
                                y += choose(26, 52, -26, -52);
                            }
                        }
                    }
                    
                    event_perform(ev_step, ev_step_normal);
                }
                
                is_activate = true;
                spell = arg6;
                damage = arg3;
                name = arg7;
                is_crit = arg8;
            }
        }
    }
    else
    {
        with (o_skill_aoe_zone)
        {
            if (is_player(main_owner))
                instance_destroy();
        }
    }
    
    scr_skill_call_buff(5948, arg2);
}
