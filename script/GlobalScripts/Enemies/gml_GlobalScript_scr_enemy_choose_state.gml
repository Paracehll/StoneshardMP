function scr_enemy_choose_state_new()
{
    if (variable_global_exists("__smh_scr_enemy_choose_state_new"))
    {
        if (global.__smh_scr_enemy_choose_state_new)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_enemy_choose_state_new", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (!ai_is_on || is_delete || ai_script == scr_blank)
    {
        state = state_blank;
        return state;
    }
    
    if (scr_instance_exists_in_list(361))
        return state;
    
    if (is_absolute_state_transition)
    {
        is_absolute_state_transition = false;
        
        if (absolute_state_transition != -4)
        {
            var _is_attack_transition = absolute_state_transition == scr_stateAttack || absolute_state_transition == scr_stateNPCCombat;
            var _is_allow = true;
            
            if (state == "flee")
            {
                if (_is_attack_transition)
                    _is_allow = false;
            }
            
            if (_is_allow)
            {
                script_execute_ext(absolute_state_transition, absoulte_state_transition_args);
                exit;
            }
        }
    }
    
    var _prev_state = state;
    var _transit_func = scr_FSM_state_get(state);
    
    if (_transit_func != -4)
        _transit_func();
    
    if (_prev_state == "threat" && _prev_state != state)
    {
        scr_threat_end();
        
        if (state == "attack" && sprite_index != flying_sprite_start)
            event_perform(ev_other, ev_animation_end);
    }
    
    return state;
}

function scr_FSM_player_update()
{
    global.ctx_fsm.target_previous = target;
    
    with (global.ctx_fsm)
    {
        player = -4;
        player_exists = instance_exists(o_player);
        
        if (player_exists)
            player = o_player.id;
    }
}

function scr_FSM_mob_define()
{
    global.ctx_fsm.is_animal = scr_is_animal();
    global.ctx_fsm.is_prey_animal = scr_is_prey_animal();
    global.ctx_fsm.is_no_prey_animal = _is_animal && !_is_prey_animal;
    global.ctx_fsm.is_npc = is_o_NPC_ancestor;
    global.ctx_fsm.is_prey_npc = ai_script == scr_enemy_choose_state_npc_prey;
    global.ctx_fsm.is_prey = _is_prey_animal || _is_prey_npc;
}

function scr_FSM_state_get(arg0)
{
    var _target_previous = target;
    var _player = -4;
    var _player_exists = instance_exists(o_player);
    
    if (_player_exists)
        _player = o_player.id;
    
    var _is_animal = scr_is_animal();
    var _is_prey_animal = scr_is_prey_animal();
    var _is_no_prey_animal = _is_animal && !_is_prey_animal;
    var _is_npc = is_o_NPC_ancestor;
    var _is_prey_npc = ai_script == scr_enemy_choose_state_npc_prey;
    var _is_prey = _is_prey_animal || _is_prey_npc;
    var _is_threat_enemy = -4;
    var _is_combat_enemy = -4;
    var _is_flee_enemy = -4;
    var _is_target_threat = false;
    var _is_target_combat = false;
    var _is_target_flee = false;
    var _ally_attack = -4;
    var _ally_npc_combat = -4;
    var _ally_flee = -4;
    
    if (state != "flee")
    {
        _ally_attack = scr_enemy_find_ally_state("attack");
        _ally_npc_combat = scr_enemy_find_ally_state("npc combat");
        _ally_flee = scr_enemy_find_ally_state("flee");
    }
    
    if (!instance_exists(_ally_flee))
        _ally_flee = -4;
    
    if (_ally_npc_combat && !instance_exists(_ally_npc_combat.target))
        _ally_npc_combat = -4;
    
    if (_ally_attack)
        fsm_ally_attacker = scr_enemy_find_ally_priority_attacker();
    
    var _threat_validate = threat_time_max > 0;
    var _is_animal_and_threat = _is_animal && _threat_validate;
    
    if (!_is_animal && !_threat_validate)
        _threat_validate = true;
    
    var _player_in_VSN = _player_exists && scr_enemy_vision_check(_player, id, true);
    var _is_hear_noise = scr_enemy_noise_hearing_check();
    var _is_noise_source_flee_array = false;
    
    if (_is_prey_npc)
    {
        _is_flee_enemy = scr_nearest_in_array(flee_array, true);
        _is_combat_enemy = scr_nearest_in_array(combat_array, true);
        var _target_array = [_is_flee_enemy, _is_combat_enemy];
        target = scr_enemy_get_priority_target(_target_array);
        _is_flee_enemy = target;
        
        if (_ally_attack)
        {
            if (_player_exists)
                _is_flee_enemy = _player;
        }
        
        if (_ally_npc_combat)
        {
            with (_ally_npc_combat)
                _is_flee_enemy = target;
        }
        
        if (scr_villagePanicGet())
        {
            if (is_player_enemy && _player_exists)
            {
                if (!instance_exists(target) || !scr_enemy_vision_check(_player, id, true))
                {
                    if (scr_tile_distance(id, _player) < 16)
                    {
                        target = _player;
                        _player_in_VSN = true;
                    }
                }
            }
        }
    }
    else if (_is_animal)
    {
        if (_is_prey_animal)
        {
            _is_flee_enemy = scr_nearest_in_array(flee_array, true);
            target = _is_flee_enemy;
        }
        else
        {
            threat_time_max = bthreat_time_max;
            var _pyrophoby = scr_passive_skill_is_open(3063, id, true);
            
            if (_pyrophoby && _pyrophoby.is_activate)
                threat_time_max *= 2;
            
            _is_threat_enemy = -4;
            _is_combat_enemy = -4;
            _is_combat_enemy = scr_nearest_in_array(combat_array, true);
            _is_threat_enemy = scr_nearest_in_array(threat_array, true);
            _is_flee_enemy = scr_nearest_in_array(flee_array, true);
            var _target_array = [_is_combat_enemy, _is_threat_enemy];
            target = scr_enemy_get_priority_target(_target_array);
            _is_target_threat = instance_exists(target) && _is_threat_enemy == target;
            _is_target_combat = instance_exists(target) && _is_combat_enemy == target;
            _is_target_flee = instance_exists(target) && _is_flee_enemy == target;
            
            if (_is_hear_noise)
            {
                with (noise_source)
                {
                    if (object_is_ancestor(object_index, o_unit))
                    {
                        if (scr_array_get_index(other.flee_array, subfaction_key) != -1)
                            _is_noise_source_flee_array = true;
                    }
                }
            }
        }
    }
    else
    {
        target = scr_nearest_in_array(combat_array, true);
    }
    
    if (!instance_exists(target) && _ally_npc_combat)
    {
        if (instance_exists(_ally_npc_combat.target))
        {
            if (object_is_ancestor(_ally_npc_combat.target.object_index, o_unit))
            {
                var _pass = true;
                
                if (_ally_npc_combat.target.is_o_NPC_ancestor)
                {
                    if (_ally_npc_combat.target.state == "KO")
                        _pass = false;
                }
                
                if (_pass)
                {
                    target = _ally_npc_combat.target;
                    
                    if (!instance_exists(_is_combat_enemy))
                        _is_combat_enemy = target;
                }
            }
        }
    }
    
    target_choosed = target;
    var _is_territorial_prey = is_territorial_prey;
    var _is_flee_enemy_in_VSN = false;
    
    if (instance_exists(_is_flee_enemy))
        _is_flee_enemy_in_VSN = scr_enemy_vision_check(_is_flee_enemy, id, true);
    
    var _is_morale_zero = morale_value <= 0;
    var _last_attacker = last_attacker;
    
    if (_last_attacker == 5376)
        _last_attacker = o_player.id;
    
    var _is_damage_taken = is_damage_taken && instance_exists(_last_attacker) && _last_attacker != id;
    
    if (fsm_damage_taken)
    {
        fsm_damage_taken = false;
        _is_damage_taken = instance_exists(_last_attacker) && _last_attacker != id;
    }
    
    var _is_last_attacker_unit = false;
    
    if (instance_exists(_last_attacker))
        _is_last_attacker_unit = object_is_ancestor(_last_attacker.object_index, o_unit);
    
    var _is_attacked_by_player = _player_exists && _is_damage_taken && is_player(_last_attacker);
    var _last_attacker_in_VSN = false;
    var _last_attacker_in_faction = false;
    
    if (_is_damage_taken && instance_exists(_last_attacker))
    {
        if (object_is_ancestor(_last_attacker.object_index, o_unit))
        {
            _last_attacker_in_faction = _last_attacker.faction_key == faction_key;
            _last_attacker_in_VSN = scr_enemy_vision_check(_last_attacker, id, true);
        }
    }
    
    var _target_is_player = _player_exists && is_player(target);
    var _target_in_VSN = scr_enemy_vision_check(target, id, true);
    var _ally_corpse_in_VSN = false;
    
    if (ally_death_trigger)
        _ally_corpse_in_VSN = true;
    
    ally_death_trigger = false;
    var _is_visible = scr_enemy_can_attack_from_FOV(target, id);
    
    if (!_is_visible && _player_exists)
    {
        if (_player_in_VSN)
            _player_in_VSN = false;
        
        if (_target_is_player)
            _target_in_VSN = false;
    }
    
    if (_is_damage_taken && instance_exists(_last_attacker) && !_last_attacker_in_VSN)
    {
        target_out_VSN = _last_attacker;
        target_out_VSN_possible = true;
    }
    
    if (!instance_exists(target))
    {
        if (target_out_VSN_possible)
        {
            if (instance_exists(target_out_VSN) && instance_is(target_out_VSN, 3804))
            {
                target = target_out_VSN;
                target_choosed = target;
            }
            else
            {
                target_out_VSN_possible = false;
            }
        }
    }
    else
    {
        target_out_VSN_possible = false;
    }
    
    switch (state)
    {
        case "idle":
        case "work":
        case "move_to_work":
        case "move_to_player":
            if (is_simple)
                return -4;
            
            if (_is_morale_zero && _target_in_VSN)
                return scr_stateFlee;
            
            if (_is_flee_enemy_in_VSN)
            {
                if (_is_no_prey_animal)
                    target = _is_flee_enemy;
                
                return scr_stateFlee;
            }
            
            if (_is_hear_noise)
            {
                if (_is_prey_animal)
                    return scr_stateFlee;
            }
            
            if (_is_no_prey_animal)
            {
                if (_is_target_threat && _target_in_VSN && _threat_validate)
                    return scr_stateTheat;
            }
            
            if (!_is_prey)
            {
                if (_player_in_VSN && !_is_animal_and_threat && _target_is_player)
                    return scr_stateAttack;
                
                if (_is_damage_taken)
                {
                    if (_is_attacked_by_player)
                    {
                        target = _last_attacker;
                        return scr_stateAttack;
                    }
                }
                
                if (_ally_corpse_in_VSN)
                    return scr_stateAttack;
                
                if (_ally_attack)
                    return scr_stateAllyAttack;
                
                if (_ally_flee && (faction_key == "Brigand" || faction_key == "Undead" || faction_key == "Vampire"))
                {
                    if (_ally_flee.is_flee_from_attack)
                        return scr_stateAttack;
                }
                
                if (_target_in_VSN)
                    return scr_stateNPCCombat;
                
                if (_is_damage_taken)
                {
                    if (!_is_attacked_by_player && _is_last_attacker_unit)
                    {
                        target = _last_attacker;
                        return scr_stateNPCCombat;
                    }
                }
                
                if (_ally_npc_combat)
                    return scr_stateAllyNPCCombat;
            }
            
            if (_is_hear_noise && object_index != o_vampire_archont)
            {
                if (!_is_prey && !_is_territorial_prey)
                {
                    var _to_search = true;
                    
                    if (_is_npc)
                    {
                        if (!is_player_enemy)
                            _to_search = false;
                    }
                    
                    if (_is_animal)
                    {
                        var _is_player_in_combat = scr_array_contains(combat_array, "Player");
                        var _is_player_in_threat = scr_array_contains(threat_array, "Player");
                        
                        if (!_is_player_in_combat && !_is_player_in_threat)
                            return -4;
                        
                        if (_is_noise_source_flee_array)
                            return -4;
                    }
                    
                    if (_to_search)
                    {
                        fsm_search_duration = noise_duration;
                        return scr_stateSearch;
                    }
                }
            }
            
            break;
        
        case "search":
            if (_is_flee_enemy)
            {
                if (_is_animal)
                    target = _is_flee_enemy;
                
                return scr_stateFlee;
            }
            
            if (_is_morale_zero)
                return scr_stateFlee;
            
            if (!_is_prey)
            {
                if (_player_in_VSN && !_is_animal_and_threat)
                {
                    target = _player;
                    return scr_stateAttack;
                }
                
                if (_is_damage_taken)
                {
                    if (_is_attacked_by_player)
                    {
                        target = last_attacker;
                        return scr_stateAttack;
                    }
                }
                
                if (_ally_corpse_in_VSN)
                    return scr_stateAttack;
                
                if (_ally_attack)
                    return scr_stateAllyAttack;
                
                if (_ally_flee && (faction_key == "Brigand" || faction_key == "Undead" || faction_key == "Vampire"))
                {
                    if (_ally_flee.is_flee_from_attack)
                        return scr_stateAttack;
                }
                
                if (_target_in_VSN && !_target_is_player)
                    return scr_stateNPCCombat;
                
                if (_is_damage_taken)
                {
                    if (!_is_attacked_by_player && _is_last_attacker_unit)
                    {
                        if (scr_unit_target_is_enemy(_last_attacker, id))
                        {
                            target = _last_attacker;
                            return scr_stateNPCCombat;
                        }
                    }
                }
                
                if (_ally_npc_combat)
                    return scr_stateAllyNPCCombat;
            }
            
            if (_is_no_prey_animal)
            {
                if (_is_target_threat && _target_in_VSN && morale_value > 50 && _threat_validate)
                    return scr_stateTheat;
            }
            
            if (fsm_search_duration > 0)
                fsm_search_duration--;
            else
                return scr_stateIdle;
            
            break;
        
        case "alarm":
            if (_is_flee_enemy_in_VSN)
            {
                if (_is_no_prey_animal)
                    target = _is_flee_enemy;
                
                return scr_stateFlee;
            }
            
            if (_is_morale_zero)
                return scr_stateFlee;
            
            if (_player_in_VSN)
                return scr_stateAttack;
            
            if (_is_damage_taken && _is_attacked_by_player)
                return scr_stateAttack;
            
            if (_ally_corpse_in_VSN)
                return scr_stateAttack;
            
            if (_ally_attack)
                return scr_stateAllyAttack;
            
            if (_ally_flee && (faction_key == "Brigand" || faction_key == "Undead" || faction_key == "Vampire"))
            {
                if (_ally_flee.is_flee_from_attack)
                    return scr_stateAttack;
            }
            
            if (_target_in_VSN)
                return scr_stateNPCCombat;
            
            if (_is_damage_taken && !_is_attacked_by_player)
            {
                if (scr_unit_target_is_enemy(_last_attacker, id))
                {
                    target = _last_attacker;
                    return scr_stateNPCCombat;
                }
            }
            
            if (_ally_npc_combat)
                return scr_stateAllyNPCCombat;
            
            if (fsm_alarm_duration > 0)
                fsm_alarm_duration--;
            else
                return scr_stateIdle;
            
            break;
        
        case "attack":
            if (!instance_exists(target))
            {
                if (_player_exists)
                {
                    target = _player;
                    _target_is_player = true;
                }
            }
            
            if (_is_morale_zero)
                return scr_stateFlee;
            
            if (_is_flee_enemy)
            {
                target = _is_flee_enemy;
                return scr_stateFlee;
            }
            
            if (!_target_is_player)
            {
                if (_target_in_VSN)
                    return scr_stateNPCCombat;
                
                if (_is_damage_taken && !_is_attacked_by_player)
                    return scr_stateNPCCombat;
                
                if (_ally_npc_combat)
                    return scr_stateAllyNPCCombat;
            }
            
            var _can_search_tile = scr_enemy_range_tile_can_search(id);
            
            if (!_can_search_tile)
            {
                if (!_player_in_VSN)
                {
                    if (time_when_player_out_VSN < 20)
                    {
                        time_when_player_out_VSN++;
                    }
                    else
                    {
                        if (_ally_attack && instance_exists(fsm_ally_attacker))
                            return scr_stateAllyAttack;
                        
                        return scr_stateAlarm;
                    }
                }
                else
                {
                    time_when_player_out_VSN = 0;
                }
            }
            
            break;
        
        case "flee":
            if (is_flee_target_exit)
                return scr_stateIdle;
            
            if (_is_flee_enemy)
            {
                target = _is_flee_enemy;
                return -4;
            }
            
            if (_player_in_VSN && _target_is_player && !_is_animal_and_threat && !_is_prey)
            {
                if (morale_value > 50 && !_is_flee_enemy_in_VSN)
                    return scr_stateAttack;
            }
            
            if (_target_in_VSN && !_target_is_player && !_is_prey)
            {
                if (morale_value > 50 && !_is_flee_enemy_in_VSN)
                    return scr_stateNPCCombat;
            }
            
            if (_is_no_prey_animal)
            {
                if (_is_target_threat && _target_in_VSN && _threat_validate && morale_value > 50)
                    return scr_stateTheat;
            }
            
            if (morale_value > 50 && !_is_flee_enemy_in_VSN)
            {
                if (time_to_idle_from_flee > 0)
                {
                    time_to_idle_from_flee--;
                    return -4;
                }
                else
                {
                    return scr_stateIdle;
                }
            }
            
            break;
        
        case "npc combat":
            if (_is_morale_zero && _target_in_VSN)
                return scr_stateFlee;
            
            if (_is_flee_enemy_in_VSN)
            {
                if (_is_no_prey_animal)
                    target = _is_flee_enemy;
                
                return scr_stateFlee;
            }
            
            var _combat_state = scr_stateAttack;
            
            if (!_target_is_player)
                _combat_state = scr_stateNPCCombat;
            
            if (_is_no_prey_animal)
            {
                if (_threat_validate && _is_target_threat && _target_in_VSN && _target_previous != target && (!_ally_npc_combat || _target_is_player))
                {
                    if (scr_tile_distance(id, target) > 1)
                        return scr_stateTheat;
                    else
                        return _combat_state;
                }
            }
            
            if (!_is_prey)
            {
                if (_player_in_VSN && _target_is_player && _threat_validate)
                    return scr_stateAttack;
                
                if (_is_damage_taken)
                {
                    if (_is_attacked_by_player && _player_exists)
                    {
                        var _validate = true;
                        
                        if (instance_exists(target))
                        {
                            if (scr_tile_distance(id, target) < scr_tile_distance(id, _player))
                                _validate = false;
                        }
                        
                        if (_validate)
                        {
                            target = _player;
                            return scr_stateAttack;
                        }
                    }
                }
            }
            
            if (!_target_in_VSN)
            {
                if (time_when_target_out_VSN < 10)
                    time_when_target_out_VSN++;
                else
                    return scr_stateIdle;
            }
            else
            {
                time_when_target_out_VSN = 0;
            }
            
            break;
        
        case "threat":
            var _to_idle = false;
            var _to_attack = false;
            var _attack_state = scr_stateAttack;
            
            if (_is_morale_zero && _target_in_VSN)
                return scr_stateFlee;
            
            if (_is_flee_enemy_in_VSN)
            {
                if (_is_no_prey_animal)
                    target = _is_flee_enemy;
                
                return scr_stateFlee;
            }
            
            if (!_is_target_threat)
            {
                if (_is_target_combat)
                {
                    if (_target_is_player)
                    {
                        _attack_state = scr_stateAttack;
                        _to_attack = true;
                    }
                    else
                    {
                        _attack_state = scr_stateNPCCombat;
                        _to_attack = true;
                    }
                }
                
                _to_idle = true;
            }
            
            var _trigger = false;
            
            if (threat_time >= threat_time_max)
            {
                threat_time = 0;
                is_threated_at_player = true;
                _trigger = true;
            }
            else
            {
                threat_time++;
            }
            
            if (_is_damage_taken && _is_last_attacker_unit)
            {
                _trigger = true;
                var _priority_current = scr_enemy_target_damage_priority_get(target, 0);
                target = _last_attacker;
                scr_enemy_target_priority_add(target, _priority_current, false);
                scr_enemy_target_priority_add(target, 30, true);
                _target_is_player = is_player(target);
            }
            
            var _combat_state = scr_stateAttack;
            
            if (!_target_is_player)
                _combat_state = scr_stateNPCCombat;
            
            if ((_is_damage_taken && _last_attacker == target) || scr_tile_distance(id, target) <= 2 || _trigger)
            {
                threat_time = 0;
                _attack_state = _combat_state;
                _to_attack = true;
            }
            
            if (_ally_attack)
            {
                _attack_state = scr_stateAllyAttack;
                _to_attack = true;
            }
            
            if (_ally_npc_combat)
            {
                _attack_state = scr_stateAllyNPCCombat;
                _to_attack = true;
            }
            
            if (!_target_in_VSN)
                _to_idle = true;
            
            if (_to_attack)
            {
                var _validate = !_target_in_VSN;
                
                if (_validate)
                {
                    if (_is_damage_taken && is_player(_last_attacker))
                        _validate = false;
                }
                
                if (_validate)
                {
                    _to_idle = true;
                    _to_attack = false;
                }
                else
                {
                    return _attack_state;
                }
            }
            
            if (_is_damage_taken && is_player(_last_attacker) && instance_exists(target) && !_target_is_player)
            {
                threat_time = 0;
                return scr_stateNPCCombat;
            }
            
            if (_to_idle)
            {
                if (threat_delay > 0)
                    threat_delay--;
                else
                    return scr_stateIdle;
            }
            
            break;
    }
    
    return -4;
}

function scr_is_animal()
{
    return object_is_ancestor(object_index, o_animals) || object_index == o_npc_miller_dog;
}

function scr_is_prey_animal()
{
    return scr_is_animal() && (object_index == o_saiga_m || object_index == o_saiga_w || object_index == o_deer_m || object_index == o_deer_w || object_index == o_squirrel || object_index == o_bunny || object_index == o_snowbunny);
}
