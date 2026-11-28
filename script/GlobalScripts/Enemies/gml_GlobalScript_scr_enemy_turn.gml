function scr_enemy_turn()
{
    var _is_moving_only = false;
    var _tileArray = array_create(0);
    
    if (argument_count > 0)
        _is_moving_only = argument[0];
    
    if (argument_count > 1)
        _tileArray = argument[1];
    
    if (array_length(_tileArray) == 0)
    {
        if (state == "idle" && !visible && instance_exists(target))
            _tileArray = [target.x, target.y];
        else
            _tileArray = scr_enemy_find_target_tile_new(_is_moving_only);
    }
    
    var _x = _tileArray[0];
    var _y = _tileArray[1];
    xPreviousTurn = x div 26;
    yPreviousTurn = y div 26;
    
    if (_x != scr_round_cell(x) || _y != scr_round_cell(y))
    {
        if (ds_list_empty(lock_turn) && (distance_limit == 0 || scr_tile_distance_xy(x_start, y_start, _x, _y) <= distance_limit))
        {
            if (!ds_list_empty(inversion) && scr_chance_value(50) && scr_tile_distance(id, target) > 1)
            {
                _x = choose(x - 26, x, x + 26);
                _y = choose(y - 26, y, y + 26);
                
                if (_x == x && y == _y)
                {
                    _x = choose(x - 26, x + 26);
                    _y = choose(y - 26, y + 26);
                }
            }
            
            var _prev_x = xx;
            var _prev_y = yy;
            var _search_state = state == "search";
            var _trap_check = _search_state;
            var _validate = !scr_enemy_next_tile_mark_get(_x div 26, _y div 26, true, _trap_check);
            
            if (pf_aoe_escape)
                _validate = true;
            
            var _turn_validate = false;
            
            if (_validate)
                _turn_validate = scr_turn(_x, _y, true);
            
            if (_validate && _turn_validate)
            {
                scr_enemy_2step_add((_x div 26) - (_prev_x div 26), (_y div 26) - (_prev_y div 26));
                scr_enemy_2step_state_check();
                
                if (movement_voice_tag != "")
                    scr_random_speech(movement_voice_tag, -4, id);
                
                if (is_turn_sound)
                {
                    if (xx != _prev_x || yy != _prev_y)
                    {
                        var main_snd = scr_random_snd_list(snd_step);
                        scr_audio_play_at(main_snd);
                    }
                }
                
                scr_hearing_noise_update("turn");
                return true;
            }
            else
            {
                var _target = scr_tile_get_instance(_x, _y, 0, 0);
                var _is_open = false;
                scr_enemy_2step_add(0, 0);
                scr_enemy_2step_state_check();
                
                if (_target && !isFakeMob)
                {
                    if (!object_is_ancestor(_target.object_index, o_unit))
                    {
                        var _target_door_validate = true;
                        
                        if (instance_is(target, 3804))
                            _target_door_validate = scr_tile_distance_min(target, _target) > 1;
                        
                        if (state == "flee")
                            _target_door_validate = true;
                        
                        if (_target_door_validate || (variable_instance_exists(_target, "can_broke") && !_target.can_broke))
                        {
                            var _enemy_object = object_index;
                            var _enemy_faction_key = faction_key;
                            var _enemy_state = state;
                            var _enemy_id = id;
                            
                            with (_target)
                            {
                                if (object_is_ancestor(object_index, o_door_parent))
                                {
                                    if (!is_execute && !is_lock)
                                    {
                                        if (!object_is_ancestor(_enemy_object, o_animals) && !object_is_ancestor(_enemy_object, o_bandit_dog_parent) && !object_is_ancestor(_enemy_object, o_Omnivore))
                                        {
                                            if (_enemy_faction_key == "Brigand")
                                            {
                                                if (_enemy_state == "alarm" || _enemy_state == "search")
                                                    scr_random_speech("doorAlarmBandit", -4, _enemy_id, true);
                                                else if (_enemy_state == "attack")
                                                    scr_random_speech("doorHostileBandit", -4, _enemy_id, true);
                                            }
                                            
                                            _is_open = true;
                                            is_lock = false;
                                            event_user(3);
                                        }
                                    }
                                }
                            }
                        }
                        
                        var _target_is_boulder = _target.object_index == o_runic_boulder;
                        var _target_boulder_is_own = false;
                        
                        if (_target_is_boulder)
                            _target_boulder_is_own = scr_unit_boulder_is_own(_target, id);
                        
                        var _is_geomancer = object_index == o_bandit_geomancer;
                        
                        if (variable_instance_exists(_target, "can_broke") && (state == "attack" || state == "npc combat" || _target_is_boulder))
                        {
                            if (!_is_open && _target.can_broke && scr_enemy_can_attack_instance(_target))
                            {
                                if (is_unit_runic_boulder_crash)
                                {
                                    with (_target)
                                        HP = 0;
                                }
                                else if (_is_geomancer && _target_is_boulder && _target_boulder_is_own)
                                {
                                    with (_target)
                                        HP = 0;
                                }
                                else
                                {
                                    _is_open = true;
                                    scr_attack(_target);
                                }
                            }
                        }
                        
                        return _is_open;
                    }
                    else if (faction_key == _target.faction_key && scr_tile_distance(id, _target) == 1)
                    {
                        if ((_target.draw_x == _target.xx && _target.draw_y == _target.yy) || _target.state == "flee" || (!is_shoot && _target.is_shoot))
                        {
                            if (scr_enemy_swap(_target))
                                return true;
                        }
                    }
                }
            }
        }
    }
    
    return false;
}
