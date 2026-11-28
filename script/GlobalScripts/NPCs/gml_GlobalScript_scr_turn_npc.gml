function scr_turn_npc(arg0, arg1, arg2 = false)
{
    if (is_moving)
        return false;
    
    var _coordinate_change = true;
    var _swap = false;
    var _can_next_step = false;
    var _x_cell = x div 26;
    var _y_cell = y div 26;
    var _prev_x = _x_cell;
    var _prev_y = _y_cell;
    
    with (o_controller)
        scr_collision_clear(newgrid, _x_cell, _y_cell);
    
    var _goal_x = ((arg0 div 26) * 26) + 13;
    var _goal_y = ((arg1 div 26) * 26) + 13;
    var _goal_x_grid = _goal_x div 26;
    var _goal_y_grid = _goal_y div 26;
    var is_close_cell = astar_get_cell(o_controller.newgrid, _goal_x_grid, _goal_y_grid);
    scr_collision_clear(o_controller.newgrid, _goal_x_grid, _goal_y_grid, false);
    scr_trap_tile_mark();
    scr_enemy_doors_mark();
    scr_pathfind_enemy_begin();
    var _access = pathfind_script(o_controller.cleangrid, temppath, x, y, _goal_x, _goal_y, true);
    _can_next_step = _access;
    var _next_x, _next_y;
    
    if (_access)
    {
        _next_x = path_get_point_x(temppath, step);
        _next_y = path_get_point_y(temppath, step);
        var _next_id = -4;
        
        with (o_controller)
            _next_id = ds_grid_get_ext(posgrid, _next_x div 26, _next_y div 26);
        
        if (instance_exists(_next_id))
        {
            if (object_is_ancestor(_next_id.object_index, o_door_parent))
            {
                with (_next_id)
                {
                    if (!is_execute && (!isQuest || !is_lock))
                    {
                        event_user(3);
                        _can_next_step = false;
                    }
                }
                
                npc_door = _next_id;
            }
            else if (is_player(_next_id))
            {
                _can_next_step = false;
                
                if (arg2)
                {
                    if (scr_enemy_swap(_next_id, arg2))
                    {
                        _can_next_step = true;
                        _swap = true;
                        _coordinate_change = false;
                        
                        if (is_close_cell == -1)
                            is_close_cell = 0;
                    }
                }
                
                if (!_can_next_step)
                {
                    if (!path_exists(_next_id.path))
                        scr_random_speech(npc_no_turn_tag, 100, id);
                    
                    _can_next_step = false;
                    scr_hintOneTime("swap");
                }
            }
            else if (object_is_ancestor(_next_id.object_index, o_unit))
            {
                _can_next_step = false;
                
                if ((_next_id.is_o_NPC_ancestor && _next_id.state != "work" && state == "move_to_work") || arg2)
                {
                    var _enemy_on_goal = (_next_id.xx div 26) == _goal_x_grid && (_next_id.yy div 26) == _goal_y_grid;
                    
                    if (scr_enemy_swap(_next_id, arg2))
                    {
                        _can_next_step = true;
                        _swap = true;
                        _coordinate_change = false;
                        
                        if (_enemy_on_goal && is_close_cell == -1)
                            is_close_cell = 0;
                    }
                }
            }
        }
    }
    
    scr_pathfind_enemy_end();
    scr_enemy_doors_unmark();
    scr_trap_tile_unmark();
    
    if (is_close_cell == -1)
    {
        with (o_controller)
            scr_collision_add(newgrid, _goal_x_grid, _goal_y_grid, 1000000, true, -4);
    }
    
    var _npc_id = id;
    var _npc_door = npc_door;
    
    if (npc_door)
    {
        if (can_close_door && global.floor_counter == 0)
        {
            can_close_door = false;
            
            with (npc_door)
            {
                var _around_allow = true;
                var _door_posgrid = ds_grid_get_ext(o_controller.posgrid, grid_x, grid_y);
                
                with (_door_posgrid)
                {
                    if (_door_posgrid != _npc_door)
                        _around_allow = false;
                }
                
                if (_around_allow)
                {
                    var _around = scr_posgrid_around_search(grid_x, grid_y, 3804, true);
                    var _around_count = array_length(_around);
                    
                    for (var i = 0; i < _around_count; i++)
                    {
                        var _around_instance = _around[i];
                        
                        if (_around_instance == _npc_id)
                            continue;
                        
                        if ((_around_instance.xx div 26) == grid_x && (_around_instance.yy div 26) == grid_y)
                        {
                            _around_allow = false;
                            break;
                        }
                    }
                }
                
                if (!_around_allow)
                    break;
                
                if (is_execute)
                {
                    event_user(3);
                    scr_collision_add_enemy(o_controller.newgrid, grid_x, grid_y);
                    exit;
                }
            }
            
            npc_door = -4;
        }
        else if (scr_tile_distance(npc_door, id) == 0)
        {
            can_close_door = true;
        }
    }
    
    if (_can_next_step)
    {
        with (o_controller)
        {
            if (astar_get_cell(newgrid, _next_x div 26, _next_y div 26) == -1)
                _can_next_step = false;
        }
        
        if (state == "move_to_exit")
        {
            if (scr_enemy_tile_priority(id, _next_x, _next_y, false, true) < 0)
            {
                _can_next_step = false;
                scr_random_speech("hostageTrap", 100, id);
            }
        }
    }
    
    if (_can_next_step && _coordinate_change)
    {
        xx = _next_x;
        yy = _next_y;
        scr_collision_add_enemy(o_controller.newgrid, xx div 26, yy div 26);
        ds_grid_set_ext(o_controller.posgrid, _prev_x, _prev_y, -4);
    }
    
    return _can_next_step;
}
