if (is_dialog)
{
    if (!instance_exists(o_trade_inventory))
        is_dialog = false;
    
    exit;
}

if (state == "KO")
{
    if (!change_ko_state())
    {
        exit;
    }
    else
    {
        with (scr_instance_exists_in_list(5921, buffs))
            instance_destroy();
    }
}

if (!ai_is_on)
    exit;

event_inherited();

if (!is_neutral)
    exit;

var _globalData = scr_npc_get_global_data(id_name, village_xy[0], village_xy[1]);

if (_globalData == -4 && !is_simple)
    exit;

if (!is_simple && scr_npc_get_global_info("is_quest", _globalData))
{
    if (global.floor_counter == 0 && state != "move_to_exit")
    {
        if (state != "jailed" && state != "transition")
            image_yscale = 1;
        
        scr_invis_enable_npc(false);
    }
    else if (state == "transition")
    {
        scr_invis_disable_npc();
    }
    else
    {
        if (scr_npc_get_global_info("state_move_to_exit"))
            state = "move_to_exit";
        
        if (state == "move_to_exit")
            scr_update_FSM_NPC();
    }
    
    exit;
}

if (!is_simple)
{
    var prev_time = time_period;
    
    if (instance_exists(o_time_controller))
        time_period = o_time_controller.time_period;
    
    scr_npc_set_global_info("current_time", time_period, _globalData);
    
    if (myfloor_counter == scr_npc_get_global_info("current_floor", _globalData))
    {
        step = 1;
        
        if (time_period != prev_time)
        {
            if (array_length(target_array) > 0)
            {
                if (target_array[time_period] != target_array[prev_time])
                    previous_target = -4;
            }
            else
            {
                previous_target = -4;
            }
        }
        
        scr_timezone_behaviour_npc(time_period);
        
        if (image_yscale != 0)
            scr_update_FSM_NPC();
        else
            scr_invis_disable_npc();
    }
    else
    {
        new_room_turns++;
        scr_invis_enable_npc(false);
    }
    
    var _current_floor = scr_npc_get_global_info("current_floor", _globalData);
    var _target_floor = ds_list_find_value(myfloor_list, time_period);
    var _next_floor = scr_npc_get_global_info("next_floor", _globalData);
    var _list_position = scr_npc_get_global_info("list_position", _globalData);
    var _is_panic = scr_villagePanicGet();
    
    if (!_is_panic)
    {
        if (_current_floor != _target_floor || _target_floor != _next_floor)
        {
            var _floor = choose_right_floor(_current_floor, _target_floor);
            scr_npc_set_global_info("next_floor", _floor);
        }
        
        if (myfloor_counter != _current_floor)
        {
            if (ds_map_find_value(_globalData, "transfer_delay"))
            {
                ds_map_set(_globalData, "transfer_delay", ds_map_find_value(_globalData, "transfer_delay") - 1);
            }
            else if (!ds_map_find_value(_globalData, "transfer_delay"))
            {
                ds_map_set(_globalData, "transfer_delay", 7);
                scr_npc_set_global_info("current_floor", scr_npc_get_global_info("next_floor", _globalData));
            }
        }
    }
    
    if (voice_kd > 0)
        voice_kd--;
    
    if (!is_sleeping && !voice_kd && !alarm_speech_count && race != "elf" && !instance_exists(o_db_crime) && object_index != o_npc_miller_dog)
    {
        if (instance_exists(o_player) && time_period != 3 && (state == "work" || state == "move_to_work" || state == "idle"))
        {
            if (scr_tile_distance(id, 5376) < 6)
            {
                var _voice_tag_array = [voice_tag];
                
                if (!is_follower)
                {
                    if (scr_globaltile_situation_exists("pest"))
                        array_push(_voice_tag_array, "npc_pest");
                    else if (scr_globaltile_situation_exists("nightmares"))
                        array_push(_voice_tag_array, "npc_nightmares");
                    else if (scr_globaltile_situation_exists("dangerousRoads"))
                        array_push(_voice_tag_array, "ambushes");
                }
                
                if (object_is_ancestor(object_index, o_npc_guard) || object_is_ancestor(object_index, o_npc_peasant))
                {
                    var _tierKey = scr_globaltile_reputation_get_tier();
                    
                    switch (_tierKey)
                    {
                        case "amity":
                            if (voice_tag_amity != "")
                                array_push(_voice_tag_array, voice_tag_amity);
                            
                            break;
                        
                        case "benevolence":
                            if (voice_tag_admiration != "")
                                array_push(_voice_tag_array, voice_tag_admiration);
                            
                            break;
                        
                        case "respect":
                            if (voice_tag_respect != "")
                                array_push(_voice_tag_array, voice_tag_respect);
                            
                            break;
                        
                        case "indifference":
                            if (voice_tag_neutral != "")
                                array_push(_voice_tag_array, voice_tag_neutral);
                            
                            break;
                        
                        case "resentment":
                            if (voice_tag_dislike != "")
                                array_push(_voice_tag_array, voice_tag_dislike);
                            
                            break;
                        
                        case "hatred":
                            if (voice_tag_hatred != "")
                                array_push(_voice_tag_array, voice_tag_hatred);
                            
                            break;
                    }
                }
                
                if (o_player.HP < (o_player.max_hp * 0.6) || scr_instance_exists_in_list(5965, o_player.buffs))
                {
                    array_push(_voice_tag_array, "npc_lowhp");
                }
                else if (instance_exists(o_rain))
                {
                    if (ds_map_find_value(global.weatherDataMap, "active"))
                    {
                        if (ds_map_find_value(global.weatherDataMap, "phase") == 1)
                            array_push(_voice_tag_array, "npc_rain1");
                        else if (ds_map_find_value(global.weatherDataMap, "phase") == 2)
                            array_push(_voice_tag_array, "npc_rain2");
                        else if (ds_map_find_value(global.weatherDataMap, "phase") == 3)
                            array_push(_voice_tag_array, "npc_rain3");
                    }
                }
                
                _voice_tag_array = array_shuffle(_voice_tag_array);
                var _voice_tag = _voice_tag_array[0];
                
                if (_voice_tag != "" && !(_voice_tag == voice_tag && time_period == 2))
                {
                    if (scr_random_speech(_voice_tag, -4, id))
                        voice_kd = 5;
                }
            }
        }
    }
}
else
{
    scr_timezone_behaviour_npc(time_period);
    scr_update_FSM_NPC();
}
