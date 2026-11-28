function scr_enemy_choose_state_animals()
{
    if (!ai_is_on)
        return "idle";
    
    var _is_flee_enemy = -4;
    var _is_threat_enemy = -4;
    var _is_combat_enemy = -4;
    _is_combat_enemy = scr_nearest_not_self(combat_array, true);
    _is_threat_enemy = scr_nearest_not_self(threat_array, true);
    _is_flee_enemy = scr_nearest_not_self(flee_array, true);
    var _target_array = [_is_combat_enemy, _is_threat_enemy];
    target = scr_enemy_get_priority_target(_target_array);
    var _targetIsPlayer = is_player(target);
    var _targetIsVisible = scr_tile_distance(id, target) <= VSN;
    
    switch (state)
    {
        case "idle":
            if (_is_flee_enemy && !_targetIsPlayer)
            {
                target = _is_flee_enemy;
                scr_stateFlee(100);
            }
            else if (_targetIsPlayer && _targetIsVisible)
            {
                scr_stateTheat();
            }
            else if (_is_threat_enemy == target && target > 0)
            {
                scr_stateTheat();
            }
            else if (_is_combat_enemy == target && target > 0)
            {
                state = "npc combat";
            }
            else if (!_targetIsPlayer && _targetIsVisible)
            {
                state = "npc combat";
            }
            else if (is_damage_taken)
            {
                if (instance_exists(last_attacker))
                {
                    for (var i = 0; i < array_length(flee_array); i++)
                    {
                        if (last_attacker.subfaction_key == flee_array[i])
                        {
                            target = last_attacker;
                            scr_stateFlee();
                            exit;
                        }
                    }
                    
                    if (last_attacker != id)
                    {
                        target = last_attacker;
                        
                        if (is_player(target))
                            scr_stateAttack();
                        else
                            state = "npc combat";
                    }
                }
            }
            else if (scr_enemy_find_ally_attack_state())
            {
                with (o_player)
                    other.target = id;
                
                scr_stateAttack();
            }
            
            break;
        
        case "threat":
            if (threat_time >= threat_time_max)
                threat_time = 0;
            else
                threat_time++;
            
            var _distance = scr_tile_distance(id, target);
            
            if (threat_time == 0)
            {
                if (_targetIsPlayer || alarmPercent >= 99.5)
                    scr_stateAttack();
                else if (target)
                    state = "npc combat";
                else
                    state = "idle";
            }
            else if ((_targetIsPlayer && _distance <= 2) || (is_damage_taken && is_player(last_attacker)) || scr_enemy_find_ally_attack_state() || ds_grid_get_ext(o_controller.markgrid, x div 26, y div 26) || scr_instance_exists_in_list(5926))
            {
                with (o_player)
                    other.target = id;
                
                scr_stateAttack();
            }
            else if (morale_value <= 0)
            {
                scr_stateFlee();
            }
            else if (!_targetIsPlayer)
            {
                if (is_damage_taken && instance_exists(last_attacker))
                {
                    if (last_attacker != id)
                    {
                        target = last_attacker;
                        state = "npc combat";
                    }
                }
                else if (_is_combat_enemy)
                {
                    target = _is_combat_enemy;
                    state = "npc combat";
                }
                else if (_distance <= 2)
                {
                    state = "npc combat";
                }
            }
            
            if (state != "threat")
                scr_threat_end();
            
            break;
        
        case "attack":
            if (morale_value <= 0)
            {
                scr_stateFlee();
            }
            else if (_is_flee_enemy)
            {
                target = _is_flee_enemy;
                scr_stateFlee();
            }
            else if (alarmPercent < 25)
            {
                state = "idle";
            }
            else if (alarmPercent <= 99 || (!_targetIsVisible && _targetIsPlayer))
            {
                scr_stateAlarm();
                
                if (instance_exists(target))
                {
                    susp_x = target.x;
                    susp_y = target.y;
                }
            }
            else if (!_targetIsPlayer && _targetIsVisible)
            {
                if (!is_player(target))
                    state = "npc combat";
            }
            else if (instance_exists(o_player))
            {
                target = o_player.id;
            }
            
            break;
        
        case "alarm":
            if ((_targetIsPlayer && alarmPercent == 100) || scr_enemy_find_ally_attack_state() || (is_damage_taken && is_player(last_attacker)))
            {
                scr_stateAttack();
            }
            else if (_is_flee_enemy)
            {
                target = _is_flee_enemy;
                scr_stateFlee();
            }
            else if (_is_threat_enemy == target && target > 0)
            {
                target = _is_threat_enemy;
                scr_stateTheat();
            }
            else if (_is_combat_enemy == target && target > 0)
            {
                target = _is_combat_enemy;
                state = "npc combat";
            }
            else if (!_targetIsPlayer && _targetIsVisible)
            {
                state = "npc combat";
            }
            else if (alarmPercent < 25)
            {
                state = "idle";
            }
            
            break;
        
        case "flee":
            if (HP > (max_hp * flee_limit) && morale_value >= 15 && alarmPercent == 100 && _targetIsPlayer)
            {
                scr_stateAttack();
            }
            else if (HP > (max_hp * 0.15) && morale_value >= 15 && ((!_targetIsPlayer && _targetIsVisible) || _is_combat_enemy || _is_threat_enemy))
            {
                if (!_is_flee_enemy)
                {
                    if (_is_combat_enemy)
                        target = _is_combat_enemy;
                    else
                        target = _is_threat_enemy;
                    
                    state = "npc combat";
                }
            }
            else if (alarmPercent < 25 && !_is_flee_enemy)
            {
                state = "idle";
            }
            
            break;
        
        case "npc combat":
            if (morale_value <= 0)
            {
                scr_stateFlee();
            }
            else if (_is_flee_enemy)
            {
                scr_stateFlee();
            }
            else if (alarmPercent == 100 && _targetIsPlayer)
            {
                scr_stateTheat();
            }
            else if (!_targetIsVisible)
            {
                if (alarmPercent < 25)
                    state = "idle";
                else
                    state = "alarm";
            }
            
            break;
    }
    
    return state;
}
