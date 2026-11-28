function scr_update_FSM()
{
    if (!ai_is_on || is_delete)
    {
        state = "idle";
        exit;
    }
    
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
            
            if (is_life && scr_chance_value(50) && !ds_list_empty(idle_animation))
            {
                if (animation_CD == 0)
                {
                    if (image_speed == 0)
                    {
                        spr = scr_random_snd_list(idle_animation);
                        sprite_index = spr;
                        image_speed = 0.5;
                        image_index = 0;
                        
                        if (!is_permanent_animation)
                            animation_CD = irandom_range(5, 10);
                        
                        is_life = false;
                        scr_set_hl();
                    }
                }
            }
            else if (is_life && scr_tile_distance_xy(x, y, x_start, y_start) < VSN)
            {
                if (scr_chance_value(66))
                {
                    if (!instance_exists(move_target))
                    {
                        var side = scr_tile_around_target(id, VSN - 1);
                        
                        if (array_length(side))
                        {
                            var _x = x_start + side[0];
                            var _y = y_start + side[1];
                            move_target = instance_furthest(_x, _y, o_enemy);
                        }
                    }
                    
                    if (instance_exists(move_target))
                    {
                        if (scr_tile_distance(id, move_target) > 2)
                        {
                            var side = scr_tile_around_target(move_target, 2);
                            
                            if (array_length(side))
                                scr_enemy_priority_path_target(x_start + side[0], y_start + side[1]);
                        }
                        else
                        {
                            move_target = -4;
                        }
                    }
                }
            }
            else if (is_life)
            {
                scr_enemy_priority_path_target(x_start, y_start);
            }
            
            break;
        
        case "attack":
            suspicious_text = ds_list_find_value(global.other_hover, 37);
            
            if (!skip_turn)
                event_user(2);
            
            skip_turn = false;
            break;
        
        case "move_to_start":
            scr_enemy_priority_path_target(xstart, ystart);
            break;
        
        case "entrance_rewind":
            if (upspeed_time > 0)
                upspeed_time--;
            else
                scr_enemy_priority_path_target(x_start, y_start);
            
            break;
        
        case "flee":
            with (o_path_target)
                instance_destroy();
            
            if (!instance_exists(target) && instance_exists(o_player))
                target = o_player.id;
            
            var _max_point = 20;
            var _action = "";
            var _consum = -4;
            var _points = 0;
            
            if (ds_list_empty(lock_skills))
            {
                for (var i = 0; i < ds_list_size(consum_list); i++)
                {
                    _points = scr_enemy_consum_get_priority(ds_list_find_value(consum_list, i), [x, y]);
                    
                    if (_points >= _max_point)
                    {
                        _max_point = _points;
                        _action = ds_list_find_value(consum_list, i);
                    }
                }
            }
            
            if (_action != "")
            {
                skill = _action;
                event_user(1);
            }
            else if (ds_list_empty(lock_turn))
            {
                var _x = x;
                var _y = y;
                var _target = -4;
                
                with (o_NPC_target)
                {
                    if (is_exit)
                    {
                        _target = id;
                        break;
                    }
                }
                
                if (!is_simple && _target && object_is_ancestor(object_index, o_NPC) && !instance_exists(o_npc_guard))
                {
                    _x = _target.x + 13;
                    _y = _target.y + 13;
                    
                    if (_x == x && _y == y)
                    {
                        var _pos_next = _target.target_tag;
                        scr_npc_set_global_info("current_floor", _pos_next);
                        scr_npc_set_global_info("next_flor", _pos_next);
                        scr_invis_enable_npc();
                    }
                }
                else
                {
                    if (!is_simple)
                    {
                        var _is_delete = false;
                        var _exitTile = instance_nearest(x, y, o_tile_transition);
                        
                        with (_exitTile)
                        {
                            if (scr_tile_distance(id, other.id) <= 1)
                                _is_delete = true;
                        }
                        
                        if (_is_delete)
                        {
                            scr_invis_enable_npc();
                            ai_is_on = false;
                            instance_destroy_enemy_not_execute();
                            exit;
                        }
                    }
                    
                    var _coordinate = scr_get_back_tiles(id, target, 2);
                    _x = x;
                    _y = y;
                    
                    if (is_array(_coordinate))
                    {
                        _x = _coordinate[0];
                        _y = _coordinate[1];
                    }
                }
                
                scr_enemy_priority_path_target(_x, _y);
            }
            
            break;
        
        case "npc combat":
            if (!skip_turn)
                event_user(2);
            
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
    }
    
    if (state != "idle" && !ds_list_empty(idle_animation) && state != "threat")
        scr_enemy_stop_animation();
    
    return state;
}
