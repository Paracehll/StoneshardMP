function scr_enemy_choose_state()
{
    if (!ai_is_on)
        return "idle";
    
    var _is_alarm = scr_enemy_ally_corpse_is_visible();
    var _is_player_attacker = scr_enemy_ally_get_attacker();
    
    if (_is_player_attacker || is_player_enemy)
    {
        if (state != "KO")
        {
            if (object_is_ancestor(object_index, o_NPC))
            {
                var _state = state;
                scr_npc_transition_to_enemy();
                state = _state;
            }
        }
    }
    
    target = scr_nearest_not_self(combat_array, true);
    var _targetIsPlayer = is_player(target);
    var _targetIsVisible = scr_tile_distance(id, target) <= VSN;
    
    switch (state)
    {
        case "idle":
        case "work":
        case "move_to_work":
        case "move_to_player":
            if ((_targetIsPlayer && alarmPercent == 100) || scr_enemy_find_ally_attack_state())
            {
                scr_stateAttack();
            }
            else if (alarmPercent > 50 && _targetIsPlayer)
            {
                scr_stateSearch();
            }
            else if (_is_alarm || _is_player_attacker)
            {
                alarmPercent = min(100, alarmPercent + 75);
                scr_stateAlarm();
            }
            else if (!_targetIsPlayer && _targetIsVisible)
            {
                state = "npc combat";
            }
            else if (is_damage_taken)
            {
                if (instance_exists(last_attacker))
                {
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
            else if (!instance_exists(o_db_crime) && state == "move_to_player" && !is_player_suspect)
            {
                var _owner = scr_glmap_getOwnerLocation();
                
                if (!scr_globaltile_get("playerInJail", _owner.x, _owner.y))
                    state = "idle";
            }
            
            break;
        
        case "alarm":
            if (!_targetIsPlayer && _targetIsVisible)
                state = "npc combat";
            else if (alarmPercent == 100 || scr_enemy_find_ally_attack_state())
                scr_stateAttack();
            else if (is_damage_taken && is_player(last_attacker))
                scr_stateAttack();
            else if (alarmPercent < 10)
                state = "idle";
            
            break;
        
        case "search":
            if (scr_enemy_find_ally_attack_state())
            {
                scr_stateAttack();
            }
            else if (_is_alarm || _is_player_attacker)
            {
                alarmPercent = min(100, alarmPercent + 75);
                scr_stateAlarm();
            }
            else if (alarmPercent < 25)
            {
                state = "idle";
            }
            else if (!_targetIsPlayer && _targetIsVisible)
            {
                state = "npc combat";
            }
            else if (alarmPercent == 100 && target != -4)
            {
                scr_stateAttack();
            }
            else if (is_damage_taken && is_player(last_attacker))
            {
                scr_stateAttack();
            }
            
            break;
        
        case "attack":
            if (morale_value <= 0)
            {
                scr_stateFlee();
            }
            else if (alarmPercent < 25)
            {
                state = "idle";
            }
            else if (alarmPercent <= 99)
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
                state = "npc combat";
            }
            else if (instance_exists(o_player))
            {
                target = o_player.id;
            }
            
            break;
        
        case "flee":
            if (HP > (max_hp * flee_limit))
            {
                if (alarmPercent == 100 && target != -4)
                    scr_stateAttack();
                else if (alarmPercent > 50 && target != -4)
                    scr_stateAlarm();
                else if (alarmPercent < 25)
                    state = "idle";
                else if (!_targetIsPlayer && _targetIsVisible)
                    state = "npc combat";
                
                if (!instance_exists(target))
                    state = "idle";
            }
            
            break;
        
        case "npc combat":
            if (morale_value <= 0)
            {
                scr_stateFlee();
            }
            else if (!_targetIsVisible || _targetIsPlayer)
            {
                if (alarmPercent == 100 && target != -4)
                    scr_stateAttack();
                else if (alarmPercent > 50 && target != -4)
                    scr_stateAlarm();
                else if (alarmPercent < 25)
                    state = "idle";
                else if (object_is_ancestor(object_index, o_NPC))
                    state = "idle";
            }
            
            break;
    }
    
    return state;
}
