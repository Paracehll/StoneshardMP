if (!scr_npc_dialogue_is_available(id))
    exit;

if (state == "KO")
    exit;

if (global.inv_select)
    exit;

is_dialog = false;

if (!instance_exists(o_trade_inventory))
{
    var _door = -4;
    var _col = -4;
    var _distance = 100;
    
    if (state == "jailed" || global.floor_counter == 0)
    {
        with (o_ldoor)
        {
            if (isQuest && is_lock)
            {
                _door = id;
                break;
            }
        }
    }
    
    if (_door)
    {
        with (o_player)
            _col = position_meeting(x, y, o_npc_dialogue_trigger);
        
        _distance = scr_tile_distance(5376, _door);
    }
    
    if ((scr_tile_distance_min(5376, id) <= 1 || _distance < 2 || _col) && !instance_exists(o_ingame_menu_button))
    {
        if (scr_globalFraction(faction_key, "Crime Status") > 0 && !scr_npc_get_global_info("is_quest"))
        {
            scr_random_speech("npc_notalk_hostile", 100, id, true);
            exit;
        }
        
        if (!is_neutral)
        {
            scr_random_speech("npc_notalk", 100, id, true);
            exit;
        }
        
        if (is_interrupt)
        {
            scr_random_speech("interruptVerren", 100, id, true);
            exit;
        }
        
        var _is_quest = scr_npc_get_global_info("is_quest");
        
        if (!_is_quest && idle_state)
        {
            var prev_state = state;
            state = "idle";
            scr_update_FSM_NPC();
            state = prev_state;
        }
        
        if (idle_state)
            scr_setside(5376);
        
        with (o_player)
        {
            scr_setside(other.id);
            context_target_id = -4;
        }
        
        var count = scr_getAgredMobsCount(true, false, true, true);
        
        if (!count)
        {
            if (_is_quest && global.floor_counter > 0)
            {
                if (scr_tile_distance(5376, id) == 1)
                {
                    var _handled = false;
                    
                    if (!instance_is(self, 4612))
                    {
                        if (state == "jailed")
                        {
                            _handled = true;
                            
                            if (!scr_dialogue_complete("prisonerTeleportIntro"))
                                scr_dialogue_start("npc_contract_prisoner");
                            
                            if (!instance_is(self, 4661))
                                scr_dialogue_contract_hostage_mark_rescued(id, true);
                        }
                        else
                        {
                            scr_dialogue_start("npc_contract_prisoner");
                            _handled = true;
                        }
                    }
                    else
                    {
                        scr_dialogue_start("npc_generic_hostage_release");
                        _handled = true;
                    }
                    
                    if (!_handled)
                        scr_npc_interact_start_dialogue();
                    
                    voice_kd = 20;
                    scr_notify("Save_NPC");
                    is_dialog = true;
                    scr_npc_change_sprite_idle();
                    state = "move_to_exit";
                    scr_npc_set_global_info("state_move_to_exit", true);
                }
                else if (place_meeting(x, y, o_contract_prison_marker))
                {
                    scr_random_speech("hostage", 100, id, true);
                }
            }
            else
            {
                if (dialog_id == "npc_generic" && scr_dialogue_contract_hostage_check_rescued(id))
                {
                    scr_dialogue_start("npc_generic_hostage_rescue_reward");
                    scr_dialogue_contract_hostage_mark_rescued(id, false);
                    var _previous_tag = variable_struct_get(self, "__pre_hostage_line_voice_tag");
                    
                    if (is_string(_previous_tag))
                    {
                        variable_struct_set(self, "__pre_hostage_line_voice_tag", undefined);
                        voice_tag = _previous_tag;
                    }
                }
                else
                {
                    scr_npc_interact_start_dialogue();
                }
                
                is_dialog = true;
                voice_kd = 20;
            }
        }
        else
        {
            scr_random_speech(_is_quest ? "hostage_notalk" : "npc_notalk", 100, id, true);
        }
    }
    else
    {
        with (o_loot)
            target_id = -4;
        
        var path;
        
        if (_door && scr_globaltile_dungeon_get("boss_alive"))
            path = scr_get_path_mp(_door);
        else
            path = scr_get_path_mp(id);
        
        if (path > 0)
            scr_player_move(path_get_x(path, 1), path_get_y(path, 1));
        
        if (path_exists(path))
            path_delete(path);
    }
}
