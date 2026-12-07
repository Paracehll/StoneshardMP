function scr_update_FSM_NPC()
{
    switch (state)
    {
        case "work":
            if (trade_state)
            {
                if (trade_state_cd)
                {
                    trade_state_cd--;
                }
                else if (array_length(target_array_switch) > 0)
                {
                    target_array = target_array_switch;
                    trade_state = false;
                }
            }
            
            if (state_kd == 0)
            {
                scr_npc_work();
                
                if (interract_distance == 2)
                {
                    if (scr_pat_prototype(x, y, 0, 1) && !scr_tile_get_instance(x, y, 0, 1))
                        placelist[1] = 1;
                    else if (scr_pat_prototype(x, y, -1, 0) && !scr_tile_get_instance(x, y, -1, 0))
                        placelist[0] = -1;
                }
            }
            else
            {
                state_kd--;
            }
            
            break;
        
        case "talk":
            state_kd--;
            
            if (state_kd <= 0)
                state = "work";
            
            break;
        
        case "move_to_work":
            if (waiting_player_time)
            {
                if (instance_exists(o_player))
                    waiting_player_time--;
            }
            else if (move_target && instance_exists(move_target))
            {
                var _target = instance_nearest(x, y, o_NPC_target);
                
                if (!scr_turn_npc(move_target.x, move_target.y))
                {
                    if (array_length(target_array) > 0)
                    {
                        if (_target && _target.is_teleport)
                        {
                            if (_target != target_array[time_period])
                            {
                                scr_npc_teleport_to_move(_target);
                                scr_setside(move_target);
                            }
                        }
                    }
                }
                else if (_target && _target.is_teleport)
                {
                    scr_collision_add_enemy(o_controller.newgrid, x / 26, y / 26);
                }
            }
            
            path_step = 0;
            break;
        
        case "idle":
            if (has_idle_state)
            {
                var _spr = idle_spr;
                
                if (has_torch)
                    _spr = sprite_get_index(sprite_get_name(default_sprite) + "_torch", idle_spr);
                
                scr_npc_change_sprite_idle(_spr);
                audio_stop_sound(work_sound);
                image_yscale = 1;
                
                if (array_length(target_array) > 0)
                {
                    var _target = previous_target;
                    
                    if (!previous_target)
                        _target = scr_npc_get_nearest_target();
                    
                    if (_target && _target.is_teleport)
                    {
                        if (_target != target_array[time_period] || instance_exists(o_db_crime) || !is_neutral)
                        {
                            scr_npc_teleport_to_move(_target);
                            scr_setside(target_array[time_period]);
                        }
                    }
                }
                
                if (object_index != o_npc_guard_brynn_arbalester)
                    depth_add = 10;
            }
            
            break;
        
        case "sleep":
            sprite_index = s_npc_elder_sleep;
            spr = sprite_index;
            image_speed = 0;
            is_life = false;
            break;
        
        case "transition":
            scr_npc_set_global_info("current_floor", scr_npc_get_global_info("next_floor"));
            new_room_turns = 1;
            scr_invis_enable_npc();
            break;
        
        case "jailed":
            is_life = false;
            sprite_index = jailed_spr;
            spr = sprite_index;
            scr_set_hl();
            break;
        
        case "move_to_exit":
            var _target_distance = 1;
            var _target = 5376;
            
            if (instance_exists(o_NPC_target) && global.floor_counter == 0)
            {
                _target_distance = 0;
                _target = 4565;
            }
            
            if (instance_exists(_target))
            {
                var _distance = scr_tile_distance(id, _target);
                var _count = scr_getAgredMobsCount(true);
                
                if (!_count)
                {
                    if ((substate == "following" || _target == 4565) && _distance > _target_distance && ds_list_empty(lock_turn))
                    {
                        if (_target_distance != 0)
                        {
                            var _tile = scr_tile_around_target(_target, 1);
                            
                            if (array_length(_tile))
                                scr_turn_npc(_target.x + _tile[0], _target.y + _tile[1]);
                        }
                        else
                        {
                            scr_turn_npc(_target.x, _target.y);
                        }
                    }
                    else if (_distance == 0 && _target == 4565)
                    {
                        if (scr_npc_change_animation(_target.npc_sprite))
                            scr_setside(5376);
                    }
                }
                else
                {
                    if (image_speed)
                        scr_enemy_stop_animation();
                    
                    _target = -4;
                    
                    with (o_enemy)
                    {
                        if (id != other.id && visible && scr_tile_distance(id, other.id) <= 3)
                        {
                            _target = id;
                            break;
                        }
                    }
                    
                    var _coordinate = scr_get_back_tiles(id, _target, 2);
                    
                    if (is_array(_coordinate))
                        scr_turn_npc(_coordinate[0], _coordinate[1]);
                }
            }
            
            break;
        
        case "move_to_player":
            if (instance_exists(o_player))
            {
                var _target_distance = 6;
                var _target = 5376;
                var _owner = scr_glmap_getOwnerLocation();
                var _is_jail = false;
                var _is_suspect = is_player_suspect;
                
                if (instance_exists(jail_target) && scr_globaltile_get("playerInJail", _owner.x, _owner.y))
                {
                    _target = jail_target;
                    _target_distance = 0;
                    _is_suspect = false;
                    _is_jail = true;
                }
                
                var _distance = scr_tile_distance(id, _target);
                
                if (_distance > _target_distance)
                {
                    if (ds_list_empty(lock_turn))
                        scr_turn_npc(_target.x, _target.y);
                }
                else if (!instance_exists(o_gui_no_click))
                {
                    if (instance_is(self, 4612))
                    {
                        _owner = scr_glmap_getOwnerLocation();
                        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
                        
                        if (_is_jail)
                            scr_dialogue_start("npc_guard_prison");
                        else if (scr_globalFraction(_faction, "Crime Status") > 0)
                            scr_dialogue_start("npc_guard_crime");
                        else if (_is_suspect)
                            scr_dialogue_start("npc_guard_crime_inv_check");
                        else
                            scr_dialogue_start();
                        
                        with (o_npc_guard)
                        {
                            if (state != "move_to_player")
                                continue;
                            
                            is_player_suspect = false;
                            state = "move_to_work";
                            scr_update_FSM_NPC();
                        }
                    }
                    else
                    {
                        scr_dialogue_start();
                    }
                    
                    agroCD = 40;
                    scr_setside(5376);
                    
                    with (o_player)
                        enemy_iteration = ds_list_size(enemylist);
                }
            }
            
            break;
    }
    
    if (state != "work")
    {
        if (interract_distance == 2)
        {
            placelist[0] = 0;
            placelist[1] = 0;
        }
    }
    
    return state;
}
