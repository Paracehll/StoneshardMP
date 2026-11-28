function scr_attack_result_hit(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    if (variable_global_exists("__smh_scr_attack_result_hit"))
    {
        if (global.__smh_scr_attack_result_hit)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_attack_result_hit", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg7 == undefined)
        arg7 = "NA";
    
    if (arg8 == undefined)
        arg8 = -4;
    
    var _targetVisible = scr_actionsLogVisible(arg0);
    var _damage_k = 1;
    var _shoot_attack = shoot_attack;
    attack_result = "hit";
    
    if (arg6)
    {
        attack_result = "crit";
        scr_attack_result_crit_modifiers_apply(arg0, arg2, arg5, arg4, arg3);
        _damage_k = CRTD / 100;
    }
    
    var _damage = max(scr_damage_calculation(arg0, _damage_k, 0, arg7, !_shoot_attack, id, false), 0);
    
    if (_shoot_attack)
        attack_result = (arg8 == -4) ? "shoot" : "throw";
    
    if (_targetVisible)
    {
        var _log_type = "";
        
        if (!_shoot_attack)
            _log_type = arg6 ? "crit" : "attack";
        else if (attack_result == "shoot")
            _log_type = arg6 ? "shotCrit" : "shot";
        else
            _log_type = arg6 ? "throwCrit" : "throwDamage";
        
        scr_actionsLogBattle(_log_type, id, arg0, _damage, arg2, _shoot_attack, arg8);
    }
    
    if (arg6)
        scr_attack_result_crit(arg0, arg2, arg5, arg3, _damage);
    
    scr_damage(arg0, _damage, attack_result, arg6);
    
    if (arg6)
        scr_attack_result_crit_post_damage(arg0, arg2, arg5, arg3, _damage);
    
    with (arg0)
        scr_skill_call_buff(1568);
    
    return _damage;
}
