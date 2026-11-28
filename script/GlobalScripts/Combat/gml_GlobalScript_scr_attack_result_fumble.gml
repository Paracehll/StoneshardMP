function scr_attack_result_fumble(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    if (variable_global_exists("__smh_scr_attack_result_fumble"))
    {
        if (global.__smh_scr_attack_result_fumble)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_attack_result_fumble", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg7 == undefined)
        arg7 = "NA";
    
    if (arg8 == undefined)
        arg8 = -4;
    
    attack_result = "fumble";
    var _shoot_attack = shoot_attack;
    var _damage = max(scr_damage_calculation(arg0, 0.5, 0, arg7, !_shoot_attack, id, false), 0);
    var _dist = random_range(-26, 26);
    var _attackerVisible = scr_actionsLogVisible(id);
    var _targetVisible = scr_actionsLogVisible(arg0);
    
    if (_shoot_attack)
        attack_result = (arg8 == -4) ? "shoot" : "throw";
    
    if (_targetVisible)
    {
        var _log_type = "";
        var _speech_type = "";
        
        if (_damage > 0)
        {
            if (arg6)
            {
                if (arg5 && arg1)
                    _speech_type = "hitFumbled";
                
                _log_type = "fumbleDodge";
            }
            else if (attack_result == "throw")
            {
                _log_type = "throwFumble";
            }
            else if (attack_result == "shoot")
            {
                _log_type = "shotFumble";
            }
            else
            {
                _log_type = "fumble";
            }
        }
        
        if (_damage > 0 && arg5 && arg1)
            _speech_type = "hitDodged";
        
        scr_actionsLogBattle(_log_type, id, arg0, _damage, arg2, _shoot_attack, arg8);
        
        if (_speech_type != "")
            scr_random_speech(_speech_type, -4, 5376, false, 16777215, 40);
    }
    
    scr_damage(arg0, _damage, attack_result, 0, true);
    
    if (_attackerVisible)
        scr_fumble_effect_create(x - _dist, y - 20);
    
    if (arg5)
    {
        scr_characterStatsUpdateAdd("fumbles", 1);
        
        if (arg1)
            scr_random_speech("hitFumbled", -4, 5376, false, 16777215, 40);
        
        if (arg3)
        {
            scr_skill_call_buff(6166, 5376, "Miss");
            scr_psy_change("MoraleSituational", -0.1, "attack_fumble");
        }
    }
    
    with (arg0)
        scr_skill_call_buff(1568);
    
    return _damage;
}
