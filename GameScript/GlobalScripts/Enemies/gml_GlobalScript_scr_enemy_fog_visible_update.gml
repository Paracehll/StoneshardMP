function scr_enemy_fog_visible_update(arg0)
{
    with (arg0)
    {
        if (x > room_width || y > room_height || x < 0 || y < 0)
            continue;
        
        if (is_visible_in_fog)
        {
            visible = true;
        }
        else if (is_visible())
        {
            if (!visible && logFOVTurns == 0)
            {
                logFOVTurns = 20;
                var _colorTag = "N/A";
                
                if (state == "attack")
                    _colorTag = "~r~";
                else if (state == "threat")
                    _colorTag = "~o~";
                else if (state == "alarm" || state == "search")
                    _colorTag = "~y~";
                else
                    _colorTag = "~w~";
                
                scr_actionsLog("enemyFOV", [scr_actionsLogGetName(id, "N/A", -1, _colorTag)]);
                
                if (object_is_ancestor(object_index, o_npc_guard) && scr_villagePunishIsAllowedRoom())
                {
                    if (is_neutral && (state == "work" || state == "idle") && scr_enemy_vision_check(5376))
                    {
                        if (scr_tile_distance(id, 5376) <= VSN && !instance_exists(o_db_crime) && scr_is_jail())
                        {
                            var _chance_mod = 1;
                            var _condition = 0;
                            
                            if (scr_globaltile_situation_exists("reinforcements"))
                                _condition += 1;
                            
                            with (o_inv_backpack_burglar)
                            {
                                if (equipped)
                                    _condition += 1;
                            }
                            
                            _chance_mod = max(1, _condition * 3);
                            
                            if (scr_chance_value(5 * _chance_mod) && (_chance_mod > 100 || scr_find_stolen_item()))
                            {
                                state = "idle";
                                is_player_suspect = true;
                                scr_update_FSM_NPC();
                                scr_stateMoveToPlayer();
                            }
                            else if (scr_globaltile_reputation_get() < 2000 && (_chance_mod > 100 || scr_chance_value(0.5 * _chance_mod)))
                            {
                                state = "idle";
                                is_player_suspect = true;
                                scr_update_FSM_NPC();
                                scr_stateMoveToPlayer();
                            }
                        }
                    }
                }
            }
            
            visible = true;
        }
        else
        {
            if ((state == "attack" || state == "threat") && scr_isStateIndicatorVisible(id))
                scr_hearing_indicator_create();
            
            if (visible && state == "attack" && scr_hearing_source_in_radius())
            {
                if (!instance_exists(o_state_megalomania))
                    scr_hearing_indicator_create();
            }
            
            visible = false;
        }
    }
}
