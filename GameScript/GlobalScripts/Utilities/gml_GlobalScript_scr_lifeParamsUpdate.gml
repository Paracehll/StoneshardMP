function scr_lifeParamsUpdate(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
{
    if (variable_global_exists("__smh_scr_lifeParamsUpdate"))
    {
        if (global.__smh_scr_lifeParamsUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_lifeParamsUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = 1;
    
    if (arg2 == undefined)
        arg2 = 1;
    
    if (arg3 == undefined)
        arg3 = 1;
    
    if (arg4 == undefined)
        arg4 = 0;
    
    if (arg5 == undefined)
        arg5 = 1;
    
    if (arg6 == undefined)
        arg6 = 1;
    
    if (arg7 == undefined)
        arg7 = 1;
    
    if (arg8 == undefined)
        arg8 = 1;
    
    if (arg9 == undefined)
        arg9 = 1;
    
    if (arg10 == undefined)
        arg10 = 1;
    
    if (arg11 == undefined)
        arg11 = 1;
    
    if (arg0 == 0)
        return false;
    
    var _turns = arg0 * 120;
    scr_states_duration_dec(5376, true, _turns);
    
    if (scr_globaltile_situation_exists("nightmares"))
    {
        arg6 = 0;
        arg7 = 0;
        arg1 *= 0.5;
        arg2 *= 0.5;
        arg3 *= 0.5;
        arg4 *= 0.5;
        arg5 *= 0.5;
        arg8 *= 0.5;
        arg9 *= 0.5;
        arg10 *= 0.5;
        arg11 *= 0.5;
    }
    
    if (arg1 > 0)
        scr_hunger_change(_turns * 0.005 * arg1);
    
    if (arg2 > 0)
        scr_thirsty_change(_turns * 0.01 * arg2);
    
    if (arg3 > 0)
        scr_intoxication_change(_turns * -0.0002 * arg3);
    
    if (arg4 > 0)
        scr_immunity_change(arg0 * arg4);
    
    if (arg5 > 0)
        scr_pain_change(5376, _turns * -0.05 * arg5);
    
    if (arg6 > 0)
        scr_psy_change("MoraleRest", arg0 * 0.2 * arg6 * scr_psy_get("RestMoraleCoef", false, 1), "sleep");
    
    if (arg7 > 0)
        scr_psy_change("SanityRest", arg0 * 0.2 * arg7 * scr_psy_get("RestSanityCoef", false, 1), "sleep");
    
    if (arg10 > 0)
        scr_fatigue_change(_turns * -0.03 * arg10, true);
    
    if (arg11 > 0)
        scr_sleep_scale_change(-arg0 * arg11);
    
    with (o_player)
    {
        var _dhp = ((max_hp * 0.05 * (Healing_Received / 100)) / (100 / Health_Restoration)) * _turns * arg8;
        scr_restore_hp(id, _dhp);
        scr_restore_mp(id, max_mp);
        var _bodyPartsMapSize = ds_map_size(Body_Parts_map);
        var _key = ds_map_find_first(Body_Parts_map);
        
        for (var _i = 0; _i < _bodyPartsMapSize; _i++)
        {
            var _wound = ds_map_find_value(Body_Parts_map, _key);
            ds_map_set(Body_Parts_map, _key, min(100, _wound + (0.004 * _turns * arg9)));
            _key = ds_map_find_next(Body_Parts_map, _key);
        }
    }
    
    with (o_skill_ico)
    {
        if (is_open && !passive)
        {
            scr_set_kd(skill, "KD", 0);
            
            with (child_skill)
                scr_set_kd(skill, "KD", 0);
        }
    }
    
    with (o_wound)
    {
        if (is_player(target))
            event_user(0);
    }
    
    with (o_inv_lantern_axonian)
        do_time_charge_restore(_turns);
}
