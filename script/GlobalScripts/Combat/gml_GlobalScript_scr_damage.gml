function scr_damage(arg0, arg1, arg2, arg3, arg4 = false)
{
    var _target_is_unit = false;
    
    if (isFakeMob)
        return 0;
    
    if (instance_exists(arg0))
    {
        if (object_is_ancestor(arg0.object_index, o_unit))
        {
            _target_is_unit = true;
            
            if (arg0.isFakeMob)
                return 0;
        }
    }
    else
    {
        return 0;
    }
    
    scr_audio_hit(arg0, arg2, arg1);
    
    if (arg2 != "throw")
    {
        scr_attack_mod(arg0, arg3, arg1, arg2);
        scr_defence_mod(arg0, arg1, arg2);
    }
    
    var _is_bleed = false;
    var _is_daze = false;
    var _is_knockback = false;
    var _is_stun = false;
    var _is_stagg = false;
    var _is_immob = false;
    
    if (instance_exists(o_player))
    {
        var _is_sling = is_player() && isSlingman;
        
        if (arg1 > 0 && !arg4 && (arg2 != "throw" || _is_sling))
        {
            if (instance_exists(arg0))
            {
                if (arg0.HP > 0)
                {
                    if (_target_is_unit && isGround != -1)
                    {
                        if (Bleeding_Chance > 0)
                        {
                            var _body_part = arg0.Body_Part;
                            var _resistance = scr_get_body_resistance(arg0, _body_part);
                            
                            if (scr_chance_value(Bleeding_Chance - _resistance))
                            {
                                scr_bleedChange(arg0, _body_part, irandom_range(6, 12), _resistance, id);
                                _is_bleed = true;
                            }
                        }
                        
                        if (Stun_Chance > 0 && scr_chance_value((Stun_Chance * Stun_Chance_Multiplier) - arg0.Stun_Resistance))
                        {
                            if (scr_effect_create(5918, 1, arg0, id))
                            {
                                scr_skill_call_passive(6461, id);
                                _is_stun = true;
                            }
                        }
                        
                        if (Knockback_Chance > 0)
                        {
                            if (scr_chance_value(Knockback_Chance - arg0.Knockback_Resistance))
                            {
                                if (arg2 == "shoot" || scr_tile_distance_min(id, arg0) == 1 || scr_tile_distance_min(arg0, id) == 1)
                                {
                                    scr_cast_knockback(id, arg0);
                                    _is_knockback = true;
                                }
                            }
                        }
                        
                        if (Daze_Chance > 0 && !_is_stun)
                        {
                            if (scr_chance_value((Daze_Chance * Daze_Chance_Multiplier) - arg0.Stun_Resistance))
                            {
                                if (scr_effect_create(5920, 2, arg0, id))
                                {
                                    scr_skill_call_passive(6461, id);
                                    _is_daze = true;
                                }
                            }
                        }
                        
                        if (Immob_Chance > 0 && scr_chance_value(Immob_Chance - arg0.Knockback_Resistance))
                        {
                            if (scr_effect_create(5922, 1, arg0, id))
                                _is_immob = true;
                        }
                        
                        if (Stagger_Chance > 0 && scr_chance_value((Stagger_Chance * Stagger_Chance_Multiplier) - arg0.Knockback_Resistance))
                        {
                            if (scr_effect_create(5917, 1, arg0, id))
                            {
                                _is_stagg = true;
                                scr_skill_call_passive(6461, id);
                            }
                        }
                        
                        with (arg0)
                        {
                            is_take_stagged = _is_stagg;
                            is_take_stun = _is_stun;
                            is_take_daze = _is_daze;
                            is_take_knockback = _is_knockback;
                        }
                        
                        if (_is_stagg || _is_knockback || _is_daze)
                            scr_skill_call_passive(6482, id, arg0);
                        
                        if (_is_bleed || _is_daze || _is_stun || _is_stagg || _is_immob)
                            scr_skill_call_passive(6596, id);
                    }
                }
            }
        }
        
        if (_target_is_unit && arg2 != "throw")
        {
            var _size = ds_list_size(buffs);
            
            for (var i = 0; i < _size; i++)
            {
                with (ds_list_find_value(buffs, i))
                {
                    attack_result = arg2;
                    damage = arg1;
                    is_dazing = _is_daze;
                    is_bleeding = _is_bleed;
                    is_knockback = _is_knockback;
                    attacker_target = arg0;
                    is_crit = arg3;
                    event_user(2);
                    damage = 0;
                    attacker_target = -4;
                }
            }
            
            _size = ds_list_size(arg0.buffs);
            
            for (var i = 0; i < _size; i++)
            {
                with (ds_list_find_value(arg0.buffs, i))
                {
                    damage = arg1;
                    attacker = other.id;
                    attack_result = arg2;
                    event_user(3);
                    arg1 += add_damage;
                    damage = 0;
                    attacker = -4;
                }
            }
        }
    }
    
    if (arg1 > 0)
    {
        if (_target_is_unit)
        {
            scr_skill_call_passive(6476, id, arg0, arg3);
            
            if (_is_knockback || _is_stagg)
                scr_skill_call_passive(6632, id, arg0);
            
            if (_is_daze || _is_stun || _is_stagg)
                scr_skill_call_passive(6635, id, arg0);
        }
        
        scr_physical_damage(arg0, arg1, arg2, arg3);
        
        with (arg0)
        {
            scr_save_damage_received(other.id, arg1);
            
            if (is_player())
            {
                if (arg3 && last_damage_taken)
                    scr_psy_change("MoraleSituational", -1 * (1 + ((2 * arg1) / max_hp)), "crit_hit");
            }
        }
    }
    
    if (!force_attack || global.contrattack)
        scr_hit_deformation(arg0);
    
    return 1;
}
