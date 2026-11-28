function scr_turn(arg0 = -1, arg1 = -1, arg2 = false)
{
    var _is_turn = false;
    
    if (ds_list_empty(lock_turn))
    {
        var _access = false;
        var _grid_x = x div 26;
        var _grid_y = y div 26;
        var _is_player = is_player();
        
        with (o_controller)
            scr_collision_clear(newgrid, _grid_x, _grid_y, true);
        
        scr_enemy_poly_cell_clear(_grid_x, _grid_y);
        scr_selfcell_swap(0);
        
        if (arg0 == -1 && arg1 == -1)
        {
            if (_is_player)
            {
                with (ds_grid_get_ext(o_controller.posgrid, self._x div 26, self._y div 26))
                {
                    if (object_is(object_index, 4563))
                        _access = false;
                }
            }
            
            _access = true;
        }
        else
        {
            path = path_add();
            var _target_cell_x = ((arg0 div 26) * 26) + 13;
            var _target_cell_y = ((arg1 div 26) * 26) + 13;
            
            if (_is_player)
            {
                _access = scr_grid_path_player(o_controller.newgrid, path, x, y, _target_cell_x, _target_cell_y, 1);
            }
            else
            {
                scr_pathfind_enemy_begin();
                scr_trap_tile_mark();
                _access = pathfind_script(o_controller.newgrid, path, x, y, _target_cell_x, _target_cell_y, 1);
                scr_trap_tile_unmark();
                scr_pathfind_enemy_end();
                
                if (is_trap_path_validate)
                {
                    var _validate = scr_enemy_path_trap_validate(path);
                    
                    if (!_validate)
                        _access = false;
                }
            }
        }
        
        scr_selfcell_swap(1);
        
        if (_access)
        {
            var _x = path_get_point_x(path, step);
            var _y = path_get_point_y(path, step);
            _grid_x = _x div 26;
            _grid_y = _y div 26;
            
            if (astar_get_cell(o_controller.newgrid, _grid_x, _grid_y) == 0)
            {
                if (xx != _x || yy != _y)
                {
                    var _can_next_step = true;
                    var _id = id;
                    var _prev_grid_x = xx div 26;
                    var _prev_grid_y = yy div 26;
                    
                    with (o_controller)
                    {
                        var _inst = ds_grid_get_ext(posgrid, _grid_x, _grid_y);
                        
                        with (_inst)
                        {
                            if (id != _id && object_is_ancestor(object_index, o_unit))
                                _can_next_step = false;
                        }
                    }
                    
                    if (_can_next_step && is_poly_cell_turn_posgrid_check_force)
                    {
                        if (!scr_enemy_poly_cell_posgrid_check(_grid_x, _grid_y, true))
                            _can_next_step = false;
                    }
                    
                    if (_can_next_step && is_water_ignore)
                    {
                        if (scr_is_ground(_x, _y) == -1)
                            _can_next_step = false;
                    }
                    
                    if (!_can_next_step)
                    {
                        if (!global.Upspeed)
                        {
                            scr_enemy_poly_cell_fill(_prev_grid_x, _prev_grid_y);
                            
                            with (o_controller)
                                scr_collision_add_enemy(newgrid, _prev_grid_x, _prev_grid_y);
                        }
                        
                        return false;
                    }
                    
                    scr_penalty_enemy_attack();
                    scr_penalty_player_attack();
                    xx = _x;
                    yy = _y;
                    diff_x = x - xx;
                    diff_y = y - yy;
                    _is_turn = true;
                    var _my_id = id;
                    _grid_x = xx div 26;
                    _grid_y = yy div 26;
                    
                    if (!is_poly_cell)
                    {
                        with (o_controller)
                        {
                            ds_grid_set_ext(posgrid, _prev_grid_x, _prev_grid_y, -4);
                            ds_grid_set_ext(posgrid, _grid_x, _grid_y, _my_id);
                        }
                    }
                    else
                    {
                        scr_enemy_poly_cell_posgrid_clear(_prev_grid_x, _prev_grid_y);
                        scr_enemy_poly_cell_posgrid_fill(_grid_x, _grid_y);
                    }
                    
                    with (o_pass_skill_stay_out)
                    {
                        target = other.id;
                        event_user(3);
                    }
                    
                    if (!_is_player)
                    {
                        with (o_enemy_pass_unsteady_gait)
                        {
                            if (owner == other.id)
                                event_user(3);
                        }
                    }
                    
                    scr_skill_call_buff(8800);
                    scr_skill_call_passive(2921);
                    scr_skill_call_buff(8012);
                    scr_skill_call_buff(9439);
                    
                    if (!global.Upspeed)
                    {
                        scr_enemy_poly_cell_fill(_grid_x, _grid_y);
                        
                        with (o_controller)
                            scr_collision_add_enemy(newgrid, _grid_x, _grid_y);
                    }
                    
                    if (_is_player)
                    {
                        scr_skill_call_buff(6102);
                        scr_skill_call_buff(1663);
                        
                        if (!o_inv_boots.children)
                        {
                            if (scr_chance_value(2.5))
                            {
                                var _bodypart = choose("legs", "rlegs");
                                scr_injuryChange(o_player.id, _bodypart, -4);
                            }
                        }
                        
                        scr_fatigue_change(o_inv_boots.children ? 0.005 : 0.0015);
                    }
                    else
                    {
                        scr_skill_call_buff(6102);
                        scr_skill_call_buff(1663);
                    }
                }
            }
        }
        
        if (!_is_turn)
        {
            if (!global.Upspeed)
            {
                _grid_x = xx div 26;
                _grid_y = yy div 26;
                scr_enemy_poly_cell_fill(_grid_x, _grid_y);
                
                with (o_controller)
                    scr_collision_add_enemy(newgrid, _grid_x, _grid_y);
            }
        }
    }
    
    return _is_turn;
}
