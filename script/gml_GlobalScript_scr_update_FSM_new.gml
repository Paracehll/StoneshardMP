function scr_update_FSM_new()
{
    if (!ai_is_on)
        state = "idle";
    
    if (global.floor_counter == 0)
        fsm_idle_dist = 6;
    else
        fsm_idle_dist = 10;
    
    var _player = -4;
    var _player_exists = instance_exists(o_player);
    
    if (_player_exists)
        _player = o_player.id;
    
    switch (state)
    {
        case "idle":
            suspicious_text = ds_list_find_value(global.other_hover, 35);
            
            if (animation_CD > 0)
                animation_CD--;
            
            if (faction_key == "Brigand")
            {
                if (instance_exists(o_rain) && global.floor_counter == 0)
                {
                    if (ds_map_find_value(global.weatherDataMap, "active"))
                        scr_random_speech("idleBanditWeather", -4, id);
                }
                
                if (isMiniboss)
                    scr_random_speech("idleBossBandit", -4, id);
                else
                    scr_random_speech("idleBandit", -4, id);
            }
            else if (faction_key == "Undead")
            {
                scr_random_speech(idle_undead_speech, -4, id);
            }
            else if (faction_key == "Vampire")
            {
                if (Tier <= 2)
                    scr_random_speech("idleProselyteHuman", -4, id);
                else if (!object_is(object_index, 9288))
                    scr_random_speech("idleProselyteMonster", -4, id);
            }
            
            if (!is_o_NPC_ancestor)
            {
                if (is_life && !has_torch && scr_chance_value(50) && !ds_list_empty(idle_animation))
                {
                    if (animation_CD == 0)
                    {
                        if (image_speed == 0)
                        {
                            var _spr = scr_random_snd_list(idle_animation);
                            scr_enemy_start_animation(_spr);
                            
                            if (!is_permanent_animation)
                                animation_CD = irandom_range(5, 10);
                        }
                    }
                }
                else if (is_life || (isIdleAnimation && is_can_patrol))
                {
                    if (fsm_idle_from_flee_time > 0)
                    {
                        fsm_idle_from_flee_time--;
                    }
                    else
                    {
                        is_trap_path_validate = true;
                        fsm_idle_point.patrol(x_start, y_start, fsm_idle_dist);
                    }
                }
            }
            
            break;
        
        case "search":
            var _search_x = noise_x;
            var _search_y = noise_y;
            scr_enemy_priority_path_target((_search_x * 26) + 13, (_search_y * 26) + 13);
            break;
        
        case "alarm":
            var _follow = true;
            var _patrol = false;
            
            if (scr_enemy_vision_check(_player))
            {
                fsm_player_last_x = _player.x;
                fsm_player_last_y = _player.y;
                _follow = true;
            }
            else if (scr_tile_distance_xy(x, y, fsm_player_last_x, fsm_player_last_y) <= 2)
            {
                _patrol = true;
            }
            
            if (fsm_player_last_x == -4 && instance_exists(_player))
            {
                fsm_player_last_x = _player.x;
                fsm_player_last_y = _player.y;
            }
            
            if (_follow)
                scr_enemy_priority_path_target(fsm_player_last_x, fsm_player_last_y);
            else if (_patrol)
                fsm_alarm_point.patrol(fsm_player_last_x, fsm_player_last_y, 10);
            
            break;
        
        case "attack":
            suspicious_text = ds_list_find_value(global.other_hover, 37);
            
            if (!skip_turn)
                event_user(2);
            
            skip_turn = false;
            fsm_attack_duration++;
            fsm_player_last_x = x;
            fsm_player_last_y = y;
            
            if (is_player(target))
            {
                with (o_player)
                {
                    other.fsm_player_last_x = x;
                    other.fsm_player_last_y = y;
                }
            }
            
            break;
        
        case "npc combat":
            if (!skip_turn)
                event_user(2);
            
            skip_turn = false;
            break;
        
        case "flee":
            if (!skip_turn && HP > 0)
                scr_FSM_flee();
            
            skip_turn = false;
            break;
        
        case "threat":
            if (image_speed == 0 && sprite_exists(threat_sprite_start))
            {
                spr = threat_sprite_start;
                
                if (is_array(threat_sound_array))
                    scr_audio_play_at(threat_sound_array[0]);
                
                if (audio_is_playing(idle_sound))
                    audio_stop_sound(idle_sound);
                
                sprite_index = spr;
                image_index = 0;
                image_speed = 1;
                is_life = false;
                scr_setside(target);
                scr_set_hl();
            }
            
            break;
        
        case "entrance_rewind":
            if (upspeed_time > 0)
            {
                upspeed_time--;
            }
            else
            {
                is_trap_path_validate = true;
                scr_enemy_priority_path_target(x_start, y_start);
            }
            
            break;
        
        case "move_to_start":
            if (is_poly_cell)
                is_poly_cell_turn_posgrid_check_force = false;
            
            scr_enemy_priority_path_target(xstart, ystart);
            
            if (is_poly_cell)
                is_poly_cell_turn_posgrid_check_force = true;
            
            break;
    }
    
    if (is_delete)
        exit;
    
    if (state != "idle" && !ds_list_empty(idle_animation) && state != "threat")
        scr_enemy_stop_animation();
}
