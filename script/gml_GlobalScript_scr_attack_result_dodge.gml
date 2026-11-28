function scr_attack_result_dodge(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    if (variable_global_exists("__smh_scr_attack_result_dodge"))
    {
        if (global.__smh_scr_attack_result_dodge)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_attack_result_dodge", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _dist = random_range(-26, 26);
    var _targetVisible = scr_actionsLogVisible(arg0);
    attack_result = "miss";
    scr_skill_call_buff(6175, arg0);
    scr_audio_play_at(choose(1465, 1466));
    
    if (_targetVisible)
    {
        arg0.ediss += 270;
        
        with (scr_dodge_effect_create(arg0.x + _dist, arg0.y))
        {
            if (arg6)
                text = ds_list_find_value(global.other_hover, 32);
        }
        
        if (!arg6)
        {
            scr_actionsLogBattle("miss", id, arg0, 0, arg2);
            
            if (arg5 && arg1)
                scr_random_speech("hitMissed", -4, id);
        }
        else
        {
            scr_actionsLogBattle("evade", id, arg0, 0, arg2);
            
            if (arg1)
            {
                if (arg5)
                    scr_random_speech("hitDodged", -4, 5376, false, 16777215, 40);
                else if (arg4)
                    scr_random_speech("miss", -4, 5376, false, 16777215, 40);
            }
        }
    }
    
    scr_damage(arg0, 0, "miss", 0);
    
    if (arg4)
    {
        scr_fatigue_change(0.1);
        scr_characterStatsUpdateAdd("dodges", 1);
    }
    else if (arg5)
    {
        if (arg3)
        {
            scr_psy_change("MoraleSituational", -0.2, "attack_miss");
            scr_skill_call_buff(6166, 5376, "Miss");
        }
        
        scr_characterStatsUpdateAdd("misses", 1);
    }
    
    return 0;
}
