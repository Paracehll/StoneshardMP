function scr_effect_create(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    if (variable_global_exists("__smh_scr_effect_create"))
    {
        if (global.__smh_scr_effect_create)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_effect_create", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = 5376;
    
    if (arg3 == undefined)
        arg3 = 5376;
    
    if (arg4 == undefined)
        arg4 = 1;
    
    if (arg5 == undefined)
        arg5 = true;
    
    if (arg6 == undefined)
        arg6 = false;
    
    if (arg7 == undefined)
        arg7 = false;
    
    if (arg8 == undefined)
        arg8 = "";
    
    if (!instance_exists(arg3))
        return -4;
    
    if (!instance_exists(arg2))
        return -4;
    
    if (!object_is_ancestor(arg3.object_index, o_unit))
        return -4;
    
    if (!object_is_ancestor(arg2.object_index, o_unit))
        return -4;
    
    var _is_player = is_player(arg2);
    
    if (_is_player)
        arg2 = 5376;
    
    var i_id = -4;
    
    if (instance_exists(arg2) && arg2.HP >= 1)
    {
        if (arg2.Coma_Immunity && arg0 == 5921)
            return -4;
        
        if (arg2.Immob_Immunity && arg0 == 5922)
            return -4;
        
        if (arg2.Stagger_Immunity && arg0 == 5917)
            return -4;
        
        if (arg2.Stun_Immunity && (arg0 == 5918 || arg0 == 5920 || arg0 == 5930))
            return -4;
        
        if (arg2.Effect_Immunity && !object_is_ancestor(arg0, o_invisible_buff))
            return -4;
        
        if (object_is_ancestor(arg0, o_mental_debuff) && scr_instance_exists_in_list(5921, arg2.buffs))
            return -4;
        
        if (object_is_ancestor(arg0, o_physical_debuff) && scr_instance_exists_in_list(5928, arg2.buffs))
            return -4;
        
        if (!object_is_ancestor(arg0, o_invisible_buff) && arg0 != 361)
        {
            if (scr_instance_exists_in_list(3362, arg2.buffs) || scr_instance_exists_in_list(361, arg2.buffs) || scr_instance_exists_in_list(5235, arg2.buffs))
                return -4;
        }
        
        var _will_to_survive = scr_instance_exists_in_list(1589, arg2.buffs);
        
        if (_will_to_survive && _will_to_survive.is_data_exist)
        {
            if (object_is_ancestor(arg0, o_condition_debuff_permanent) || object_is_ancestor(arg0, o_state_negative) || object_is_ancestor(arg0, o_wound_debuff))
                return -4;
        }
        
        var _effect = scr_guiCreateInteractive(-4, arg0, 0, -5000, -5000);
        
        if (!_effect)
            return -4;
        
        with (_effect)
        {
            if (!_is_player)
            {
                persistent = false;
                is_enemy_modificator = true;
            }
            
            guiVisibility = false;
            scr_guiVisibleUpdate(id, false);
            target = arg2;
            owner = arg3;
            duration = arg1;
            stage = arg4;
            
            if (duration == -1)
                have_duration = false;
            
            if (have_duration && object_is_ancestor(object_index, o_debuff) && object_index != o_db_wet && object_index != o_db_hunters_mark && !instance_is(id, 5908))
            {
                if (max_duration != 1)
                    duration = ceil(duration * (1 - (target.Fortitude / 100)));
            }
            else
            {
                duration = math_round(duration);
            }
            
            if (!target.buffs_is_change)
            {
                if (duration >= 0 && have_duration)
                    duration++;
            }
            
            if (target.buff_end_turn)
            {
                if (object_index != o_db_soul_sacrifice)
                    is_next_turn = true;
            }
            
            i_id = id;
            is_crit = arg6;
            is_load = arg7;
            event_perform(ev_alarm, 1);
            
            if (!is_delete && data && is_data_exist)
            {
                with (target)
                    ds_list_add(buffs, other.id);
                
                if (!arg5)
                    buff_snd = -4;
                
                if (restore_owner && arg8 != "")
                {
                    var _owner_find = -4;
                    
                    if (arg8 == "player")
                    {
                        _owner_find = 5376;
                    }
                    else
                    {
                        arg8 = string_split_custom(arg8, "/");
                        _owner_find = scr_instance_find(scr_round_cell(real(argument8[0])) + 13, scr_round_cell(real(argument8[1])) + 13);
                    }
                    
                    if (_owner_find == -4)
                    {
                        instance_destroy();
                        return -4;
                    }
                    else
                    {
                        owner = _owner_find;
                    }
                }
                
                event_perform(ev_alarm, 2);
                
                if (_is_player)
                    scr_noise_produce(scr_noise_debuff(object_index), target.grid_x, target.grid_y);
            }
        }
    }
    
    return i_id;
}

function scr_effect_update(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_effect_update"))
    {
        if (global.__smh_scr_effect_update)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_effect_update", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg3 == undefined)
        arg3 = 1;
    
    var _instance = -4;
    
    if (instance_exists(arg1))
    {
        with (arg0)
        {
            if (instance_exists(target) && target.id == arg1.id)
                duration = math_round(arg2 + !target.buffs_is_change);
        }
        
        if (scr_instance_in_list(arg0, arg1.buffs, 0) < arg3)
        {
            var _he_from = gml_Script_scr_he_applier(arg1, -1, arg0, "", 0);
            _instance = scr_effect_create(arg0, arg2, arg1, arg1);
            
            if (instance_exists(_instance))
            {
                _instance.he_from = _he_from;
                _instance.he_foreign = _he_from == -4 || !is_player(_he_from);
            }
        }
    }
    
    return _instance;
}
