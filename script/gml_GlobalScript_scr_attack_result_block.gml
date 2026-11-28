function scr_attack_result_block(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
{
    if (variable_global_exists("__smh_scr_attack_result_block"))
    {
        if (global.__smh_scr_attack_result_block)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_attack_result_block", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg9 == undefined)
        arg9 = "NA";
    
    if (arg10 == undefined)
        arg10 = -4;
    
    var _damage = 0;
    var _damage_k = 1;
    var _blockPower = arg0.Block_Power;
    var _targetVisible = scr_actionsLogVisible(arg0);
    var _shoot_attack = shoot_attack;
    attack_result = "block";
    
    if (arg6)
    {
        attack_result = "fumbleBlock";
        _damage_k = 0.5;
    }
    else if (arg8)
    {
        attack_result = "critBlock";
        scr_attack_result_crit_modifiers_apply(arg0, arg2, arg5, arg4, arg3);
        _damage_k = CRTD / 100;
    }
    
    _damage = scr_damage_calculation(arg0, _damage_k, _blockPower, arg9, !_shoot_attack, id, false);
    
    if (_shoot_attack)
        attack_result = (arg10 == -4) ? "shoot" : "throw";
    
    if (_targetVisible)
    {
        var _image_xscale = image_xscale;
        var _dir = -45;
        var _offset = 12;
        
        if (!_shoot_attack)
        {
            _dir = point_direction(x, y, arg0.x, arg0.y);
            _offset = 0;
        }
        
        with (arg0)
        {
            ediss = 200;
            
            with (scr_block_effect_create(id, _dir, _offset))
                image_xscale = _image_xscale;
            
            if (_shoot_attack)
                scr_hit_deformation(id, 5671);
        }
        
        var _log_type = "";
        
        if (_damage > 0)
        {
            if (attack_result == "shoot")
                _log_type = arg6 ? "shotBlockPartFumble" : (arg8 ? "shotBlockPartCrit" : "shotBlockPart");
            else if (attack_result == "throw")
                _log_type = arg6 ? "throwBlockPartFumble" : (arg8 ? "throwBlockPartCrit" : "throwBlockPart");
            else if (arg7)
                _log_type = "blockPartDodge";
            else if (arg6)
                _log_type = "blockPartFumble";
            else if (arg8)
                _log_type = "blockPartCrit";
            else
                _log_type = "blockPart";
        }
        else if (attack_result == "shoot")
        {
            _log_type = arg6 ? "shotBlockFullFumble" : (arg8 ? "shotBlockFullCrit" : "shotBlockFull");
        }
        else if (attack_result == "throw")
        {
            _log_type = arg6 ? "throwBlockFullFumble" : (arg8 ? "throwBlockFullCrit" : "throwBlockFull");
        }
        else if (arg7)
        {
            _log_type = "blockFullDodge";
        }
        else if (arg6)
        {
            _log_type = "blockFullFumble";
        }
        else if (arg8)
        {
            _log_type = "blockFullCrit";
        }
        else
        {
            _log_type = "blockFull";
        }
        
        scr_actionsLogBattle(_log_type, id, arg0, _damage, arg2, _shoot_attack, arg10);
    }
    
    if (_damage == 0)
        scr_skill_call_buff(6175, arg0);
    
    if (arg8)
        scr_attack_result_crit(arg0, arg2, arg5, arg3, _damage);
    
    scr_damage(arg0, _damage, attack_result, arg8, arg6);
    
    if (attack_result == "shoot")
    {
        with (o_pass_skill_ultimate_resilience)
        {
            if (instance_exists(owner) && owner.id == arg0 && is_open)
            {
                attack_result = "block";
                damage = _damage;
                event_user(4);
                break;
            }
        }
    }
    
    if (arg8)
        scr_attack_result_crit_post_damage(arg0, arg2, arg5, arg3, _damage);
    
    if (arg4)
    {
        scr_characterStatsUpdateAdd("blocks", 1);
        scr_fatigue_change(0.03);
        scr_duration_decrese_shield(id);
        
        if (_damage > 0)
            scr_duration_decrese((arg0.duration_damage - _tmpBlockReduction) * 0.1, scr_get_body_slot(arg0.Body_Part), id);
        
        if (arg1)
            scr_random_speech("hitFullyBlocked", -4, arg0, false, 16777215, 40);
    }
    else if (arg5)
    {
        scr_characterStatsUpdateAdd("fumbles", 1);
        
        if (arg3)
            scr_skill_call_buff(6166, 5376, "Hit");
    }
    
    with (arg0)
        scr_skill_call_buff(1568);
    
    return _damage;
}
