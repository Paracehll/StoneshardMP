function scr_attack(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_attack"))
    {
        if (global.__smh_scr_attack)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_attack", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = false;
    
    if (arg2 == undefined)
        arg2 = false;
    
    attack_result = "";
    is_deal_damage = false;
    
    if (!instance_exists(arg0))
        return 0;
    
    if (object_is(arg0.object_index, 3795))
        return 0;
    
    if (ds_list_empty(lock_attack))
    {
        var _id = id;
        var _isPlayerAttacker = is_player(_id);
        var _isPlayerTarget = is_player(arg0);
        var _isUnitTarget = object_is_ancestor(arg0.object_index, o_unit);
        var _damage = 0;
        var _hit = 1;
        
        if (_isPlayerAttacker)
            scr_characterStatsUpdateAdd("attacks", 1);
        
        arg0.last_attacker = _id;
        scr_setside(arg0);
        
        if (!force_attack)
        {
            if (_isPlayerAttacker)
                last_skill = -4;
            
            scr_skill_call_buff(5929, _id);
            
            if (!visible)
                scr_unitTurnNext(3);
            else
                scr_unitTurnNext(global.TurnDelay);
        }
        else if (arg1)
        {
            scr_skill_call_passive(6473, _id);
        }
        
        if (_isUnitTarget)
            scr_attack_modifiers_apply(arg0, arg2);
        
        var _isFumble = scr_chance_value(FMB);
        var _isCrit = false;
        var _isBlock = scr_chance_value(arg0.PRR) && arg0.Block_Power >= 1;
        var _evade = false;
        var _isDodge = false;
        var _hit_chance = Hit_Chance;
        var _target_evs = arg0.EVS;
        var _isFumbleDodge = false;
        _damage = 0;
        
        if (_target_evs < 0)
            _hit_chance += abs(_target_evs);
        
        if (scr_chance_value(_hit_chance))
        {
            if (_target_evs >= 0)
            {
                if (scr_chance_value(_target_evs - max(0, Hit_Chance - 100)))
                {
                    _isDodge = true;
                    _evade = true;
                }
            }
            
            if (!_isFumble)
            {
                if (_isDodge)
                {
                    _isFumble = true;
                    _isDodge = false;
                    _isFumbleDodge = true;
                }
                else
                {
                    _isCrit = scr_chance_value(CRT * (1 - (arg0.Crit_Avoid / 100)));
                }
            }
        }
        else
        {
            _isDodge = true;
        }
        
        _hit = !_isDodge;
        
        if (_isDodge)
        {
            _damage = scr_attack_result_dodge(arg0, arg2, arg1, _isUnitTarget, _isPlayerTarget, _isPlayerAttacker, _evade);
        }
        else
        {
            if (_isBlock)
            {
                _damage = scr_attack_result_block(arg0, arg2, arg1, _isUnitTarget, _isPlayerTarget, _isPlayerAttacker, _isFumble, _isFumbleDodge, _isCrit);
                
                if (!_damage)
                    _hit = 0;
            }
            else if (_isFumble)
            {
                _damage = scr_attack_result_fumble(arg0, arg2, arg1, _isUnitTarget, _isPlayerTarget, _isPlayerAttacker, _isFumbleDodge);
            }
            else
            {
                _damage = scr_attack_result_hit(arg0, arg2, arg1, _isUnitTarget, _isPlayerTarget, _isPlayerAttacker, _isCrit);
            }
            
            if (_isUnitTarget)
                scr_skill_call_buff(6166, 5376, "Hit");
            
            with (arg0)
            {
                if (object_index == o_bandit_prospector)
                {
                    if (Body_Part == "head")
                        scr_random_speech("barkMiner");
                }
            }
            
            scr_noise_attack_check(id, arg0);
        }
        
        if (!_isDodge)
        {
            if (_isPlayerAttacker)
            {
                var _k = _isFumble ? 0.1 : 0.05;
                scr_duration_decrese_simple(_k, scr_get_weapon_id_equipped(), "hit");
            }
            else if (_isPlayerTarget)
            {
                if (!_isBlock)
                    scr_duration_decrese(arg0.duration_damage * 0.1, scr_get_body_slot(arg0.Body_Part), id);
            }
        }
        
        if (!_isDodge && instance_exists(arg0))
        {
            if (_isUnitTarget && arg0.Damage_Returned)
            {
                var _all_damage = Slashing_Damage + Piercing_Damage + Blunt_Damage + Rending_Damage + Unholy_Damage + Sacred_Damage + Psionic_Damage + Arcane_Damage + Fire_Damage + Frost_Damage + Caustic_Damage + Poison_Damage + Shock_Damage;
                
                with (arg0)
                {
                    scr_enemy_damage_reset();
                    Arcane_Damage = _all_damage;
                    var _returnedDamage = scr_damage_calculation(_id, Damage_Returned / 100, 0);
                    
                    if (_returnedDamage > 0)
                    {
                        scr_actionsLog("reflectDamage", [scr_actionsLogGetName(id), scr_colorTextStringColorTagApply(_returnedDamage, "~w~")]);
                        scr_simple_damage(_id, _returnedDamage);
                    }
                    else
                    {
                        scr_actionsLog("noDamage", [scr_actionsLogGetName(_id), scr_actionsLogGetName(id)]);
                    }
                    
                    with (_id)
                        scr_skill_call_buff(1568);
                    
                    if (!_isPlayerTarget)
                        scr_enemy_damage_load();
                }
            }
        }
        
        if (!arg1)
        {
            if (_isUnitTarget)
            {
                with (arg0)
                {
                    if (stats_is_change)
                        scr_atr_calc_combat();
                }
                
                var _isCTA = scr_attack_counter_chance(arg0, _isPlayerTarget);
                
                if (_isCTA && scr_tile_distance_min(id, arg0) == 1)
                    scr_contattack(arg0, id);
            }
        }
        else if (!_isFumble && !_isDodge)
        {
            if (_isPlayerAttacker)
            {
                scr_skill_change_KD(6505);
                scr_characterStatsUpdateAdd("counters", 1);
            }
            else
            {
                if (_isPlayerTarget)
                    scr_characterStatsUpdateAdd("countersReceived", 1);
                
                scr_skill_change_KD_enemy("Feint_Swing");
            }
        }
        
        if (_isPlayerAttacker)
        {
            if (_isCrit && !is_aoe_attack)
                scr_attack_result_crit_aoe(arg0, _isPlayerAttacker, arg1, arg2);
            
            if (_damage == 0)
            {
                with (arg0)
                {
                    if (object_is_ancestor(object_index, o_NPC))
                        scr_npc_attack_crime();
                }
            }
        }
        
        return _hit;
    }
}
