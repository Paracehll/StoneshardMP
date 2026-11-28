function scr_npc_transition_to_enemy(arg0 = true)
{
    if (state == "transition" || state == "jailed" || !ai_is_on || is_ignored_by_enemies)
        exit;
    
    if (is_neutral)
    {
        is_neutral = false;
        
        if (arg0)
        {
            scr_villagePanicOn();
            
            with (o_NPC)
            {
                event_user(7);
                is_player_enemy = true;
                scr_add_to_enemy_list("Player", combat_array);
            }
        }
        else
        {
            event_user(7);
            is_player_enemy = true;
        }
        
        state = "idle";
        scr_update_FSM_NPC();
        
        if (is_player_enemy)
            scr_setside(5376);
        
        if (ai_script == scr_enemy_choose_state_npc_prey)
        {
            if (instance_exists(o_player))
                scr_add_to_enemy_list("Player", combat_array);
            
            if (!is_simple)
                scr_stateFleeAbs();
        }
        else
        {
            scr_stateAttackAbs();
        }
        
        if (fight_sprite != -4)
        {
            if (instance_exists(o_db_dark))
                scr_enemy_toggle_torch(false);
            
            scr_npc_change_sprite_idle(fight_sprite);
        }
        
        scr_add_to_enemy_list("Player");
    }
}

function scr_npc_attack_crime()
{
    if (variable_global_exists("__smh_scr_npc_attack_crime"))
    {
        if (global.__smh_scr_npc_attack_crime)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_npc_attack_crime", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (object_is_ancestor(object_index, o_stupid_beast))
        return false;
    
    var _show_dialogue = !instance_exists(o_db_crime);
    var _trigger_is_active = false;
    
    with (o_npc_attack_warning_trigger)
    {
        if (owner == other.id)
        {
            _trigger_is_active = true;
            break;
        }
    }
    
    if (_trigger_is_active)
        return 0;
    
    if (_show_dialogue)
    {
        if (attack_count < attack_tolerance && !is_player_enemy && HP > 0)
        {
            var _is_knockback = scr_instance_exists_in_list(6189);
            
            if (idle_state || _is_knockback)
            {
                var _prev_state = state;
                state = "idle";
                scr_update_FSM_NPC();
                scr_setside(5376);
                
                if (_prev_state == "work")
                    state = _is_knockback ? "move_to_work" : _prev_state;
                else
                    state = _prev_state;
            }
            
            if (++attack_count == attack_tolerance && attack_count > 1)
            {
                if (ai_is_on)
                {
                    with (instance_create_depth(x, y, 0, o_npc_attack_warning_trigger))
                    {
                        owner = other.id;
                        dialog_id = "npc_attack_warning";
                    }
                }
            }
            else
            {
                last_attacker = -4;
                
                if (ai_is_on)
                {
                    with (instance_create_depth(x, y, 0, o_npc_attack_warning_trigger))
                    {
                        owner = other.id;
                        dialog_id = "npc_attack_warning";
                    }
                }
            }
            
            return false;
        }
    }
    
    scr_characterStatsNpcType();
    
    if (!scr_globaltile_get("has_crime"))
    {
        if (instance_exists(o_breweryArgoStart))
        {
            with (o_breweryArgoStart)
                event_perform(ev_alarm, 1);
        }
        else
        {
            scr_npc_transition_to_enemy(false);
        }
        
        return false;
    }
    
    if (scr_globaltile_get("playerInJailTime"))
        return false;
    
    var _is_attack = false;
    
    if (scr_isSafeLocation())
    {
        var _owner = scr_glmap_getOwnerLocation();
        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        var _attack_count = scr_globalFraction(_faction, "Attack_Count");
        
        if (__is_undefined(_attack_count))
        {
            scr_globalFraction(_faction, "Attack_Count", 1);
            _attack_count = 1;
        }
        else
        {
            _attack_count++;
            scr_globalFraction(_faction, "Attack_Count", _attack_count);
        }
        
        var _jail = scr_is_jail();
        
        with (o_NPC)
            event_user(7);
        
        if (_jail == -4)
        {
            _is_attack = true;
            scr_globalFraction(_faction, "Crime_State", 2);
            scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 4, -750, 1000, "assault");
        }
        else if (_attack_count < 2)
        {
            scr_random_speech(voice_tag_crimeBrawl, 100, id, true);
            scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 4, -750, 1000, "assault");
            
            with (o_npc_guard)
            {
                if (state != "KO")
                    scr_stateMoveToPlayer();
            }
            
            last_attacker = -4;
            is_neutral = false;
            state = "idle";
            scr_update_FSM_NPC();
            
            if (instance_exists(o_db_crime_dead_or_alive))
            {
                if (ai_script == scr_enemy_choose_state_npc_prey)
                    scr_stateFleeAbs();
                else
                    scr_stateAttackAbs();
            }
            
            if (fight_sprite != -4)
            {
                is_sleeping = false;
                
                if (instance_exists(o_db_dark))
                    scr_enemy_toggle_torch(false);
                
                scr_npc_change_sprite_idle(fight_sprite);
            }
        }
        else
        {
            scr_globalFraction(_faction, "Crime_State", 2);
            scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status"), 0, 0);
            _is_attack = true;
        }
    }
    else
    {
        _is_attack = true;
    }
    
    if (_is_attack)
        scr_npc_transition_to_enemy();
}
