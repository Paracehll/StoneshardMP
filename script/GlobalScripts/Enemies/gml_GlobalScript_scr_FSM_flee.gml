function scr_FSM_flee()
{
    with (o_path_target)
        instance_destroy();
    
    fsm_idle_from_flee_time = 5;
    var _assign_player_as_target = false;
    
    if (!instance_exists(target))
    {
        if (is_o_NPC_ancestor)
        {
            if (is_player_enemy)
                _assign_player_as_target = true;
            else
                is_flee_target_exit = true;
        }
        else
        {
            _assign_player_as_target = true;
        }
    }
    
    if (_assign_player_as_target)
    {
        if (instance_exists(o_player))
            target = o_player.id;
    }
    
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
                if (!scr_instance_exists_in_list(5204))
                {
                    var _pos_next = _target.target_tag;
                    scr_npc_set_global_info("current_floor", _pos_next);
                    scr_npc_set_global_info("next_flor", _pos_next);
                }
                
                scr_invis_enable_npc();
            }
        }
        else
        {
            if (!is_simple)
            {
                if (!is_o_NPC_ancestor)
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
                        if (!scr_instance_exists_in_list(5204))
                        {
                            scr_invis_enable_npc();
                            ai_is_on = false;
                            instance_destroy_enemy_not_execute();
                        }
                        else
                        {
                            scr_invis_enable_npc();
                        }
                        
                        exit;
                    }
                }
            }
            
            var _flee_x, _flee_y;
            
            if (instance_exists(target))
            {
                var _in_dungeon = scr_is_in_dungeon();
                
                if (_in_dungeon)
                {
                    var _flee_array = scr_flee_simple_pf(target, 2);
                    _flee_x = _flee_array[0];
                    _flee_y = _flee_array[1];
                }
                else if (!is_o_NPC_ancestor)
                {
                    var _angle = point_direction(target.x div 26, target.y div 26, grid_x, grid_y);
                    var _rx = dcos(_angle);
                    var _ry = -dsin(_angle);
                    var _cx = x / room_width;
                    var _cy = y / room_height;
                    var _sx = (_rx > 0) ? 1 : -1;
                    var _sy = (_ry > 0) ? 1 : -1;
                    var _hround = (_sx == 1) ? ceil : floor;
                    var _vround = (_sy == 1) ? ceil : floor;
                    var _eps = math_get_epsilon();
                    var _ax = _hround(_cx + (_eps * _sx)) - _cx;
                    var _ay = (_ry / _rx) * _ax;
                    var _by = _vround(_cy + (_eps * _sy)) - _cy;
                    var _bx = (_rx / _ry) * _by;
                    
                    if (point_distance(0, 0, _ax, _ay) < point_distance(0, 0, _bx, _by))
                    {
                        _cx += _ax;
                        _cy += _ay;
                    }
                    else
                    {
                        _cx += _bx;
                        _cy += _by;
                    }
                    
                    _flee_x = _cx * room_width;
                    _flee_y = _cy * room_height;
                    var _binary_search = scr_enemy_flee_point_search(_flee_x, _flee_y);
                    
                    if (_binary_search[2])
                    {
                        _flee_x = _binary_search[0];
                        _flee_y = _binary_search[1];
                    }
                    else
                    {
                        var _flee_array = scr_flee_simple_pf(target, 2);
                        _flee_x = _flee_array[0];
                        _flee_y = _flee_array[1];
                    }
                    
                    var _side_xy = scr_near_side_find(x, y);
                    
                    if ((_side_xy[2] div 26) <= 5)
                    {
                        if (astar_get_cell(o_controller.newgrid, _side_xy[0], _side_xy[1]) != -1)
                        {
                            _flee_x = _side_xy[0];
                            _flee_y = _side_xy[1];
                        }
                    }
                    
                    _flee_x = clamp(_flee_x, 39, (room_width - 52) + 13);
                    _flee_y = clamp(_flee_y, 39, (room_height - 52) + 13);
                }
                else
                {
                    var _next = scr_npc_flee_motion(target.x, target.y, 104);
                    var _next_x = _next[0];
                    var _next_y = _next[1];
                    var _next_vec_len = point_distance(0, 0, _next_x, _next_y);
                    var _next_x_norm = _next_x;
                    var _next_y_norm = _next_y;
                    var _check_x = x + _next_x;
                    var _check_y = y + _next_y;
                    var _can_move = false;
                    var _newgrid = o_controller.newgrid;
                    
                    if (_next_vec_len > 0)
                    {
                        _next_x_norm /= _next_vec_len;
                        _next_y_norm /= _next_vec_len;
                    }
                    
                    repeat (12)
                    {
                        if (astar_get_cell(_newgrid, _check_x div 26, _check_y div 26) == -1)
                        {
                            _check_x += (_next_x_norm * 26);
                            _check_y += (_next_y_norm * 26);
                        }
                        else
                        {
                            _can_move = true;
                            break;
                        }
                    }
                    
                    if (_can_move)
                    {
                        _flee_x = ((_check_x div 26) * 26) + 13;
                        _flee_y = ((_check_y div 26) * 26) + 13;
                    }
                    else
                    {
                        var _flee_array = scr_flee_simple_pf(target, 2);
                        _flee_x = _flee_array[0];
                        _flee_y = _flee_array[1];
                    }
                    
                    _flee_x = clamp(_flee_x, 39, (room_width - 52) + 13);
                    _flee_y = clamp(_flee_y, 39, (room_height - 52) + 13);
                }
            }
            else
            {
                _flee_x = x;
                _flee_y = y;
            }
            
            _x = _flee_x;
            _y = _flee_y;
        }
        
        var _res = scr_enemy_priority_path_target(_x, _y, true);
    }
}
