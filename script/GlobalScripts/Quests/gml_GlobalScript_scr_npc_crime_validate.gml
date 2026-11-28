function scr_npc_crime_validate(arg0 = id)
{
    with (arg0)
    {
        var _owner = scr_glmap_getOwnerLocation();
        var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        var _db_crime = instance_exists(o_db_crime_dead_or_alive);
        var _is_panic = scr_villagePanicGet();
        var _player_to_enemy_array = false;
        
        if (_db_crime)
        {
            _player_to_enemy_array = true;
        }
        else if (_is_panic)
        {
            if (_fraction == -4 || !scr_globaltile_get("has_crime"))
                _player_to_enemy_array = true;
        }
        
        if (_db_crime || _is_panic)
        {
            if (_player_to_enemy_array)
                scr_add_to_enemy_list("Player");
            
            if (ai_script == scr_enemy_choose_state_npc_prey)
            {
                if (is_neutral)
                {
                    is_neutral = false;
                    scr_stateIdle();
                    scr_update_FSM_NPC();
                }
            }
            else if (!object_is_ancestor(object_index, o_npc_guard))
            {
                if (state == "work" || state == "move_to_work")
                    state = "idle";
            }
        }
    }
}
