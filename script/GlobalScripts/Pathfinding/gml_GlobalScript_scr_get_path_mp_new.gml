function scr_get_path_mp_new(arg0)
{
    if (!instance_exists(arg0))
        return -4;
    
    if (!instance_exists(o_player))
        return -4;
    
    var _clear_cell_step = 4;
    var _target_in_grid = false;
    var _player = 5376;
    var _player_x = _player.x;
    var _player_y = _player.y;
    var _start_x = _player_x div 26;
    var _start_y = _player_y div 26;
    var _cell_distance = -4;
    
    with (arg0)
        _target_in_grid = in_grid;
    
    var _tgrid = o_controller.newgrid.temp_grid;
    ds_grid_clear(_tgrid, false);
    var _placelist = arg0.placelist;
    var _clear_cell_num = 0;
    var _placelist_size = array_length(_placelist);
    var _instance_x = arg0.grid_x;
    var _instance_y = arg0.grid_y;
    var _finish_x = _instance_x;
    var _finish_y = _instance_y;
    
    if (_placelist_size > 0)
    {
        _finish_x += _placelist[0];
        _finish_y += _placelist[1];
    }
    
    var _newgrid = o_controller.newgrid;
    var _path_final = path_add();
    var _path_access = false;
    
    for (i = 0; i < _placelist_size; i += 2)
    {
        var _place_x = _instance_x + _placelist[i];
        var _place_y = _instance_y + _placelist[i + 1];
        var _prev = ds_grid_get_ext(_tgrid, _place_x, _place_y);
        
        if (_prev)
            continue;
        
        global.astar_calc_cache[_clear_cell_num] = _place_x;
        global.astar_calc_cache[_clear_cell_num + 1] = _place_y;
        global.astar_calc_cache[_clear_cell_num + 2] = astar_get_weight(o_controller.newgrid, _place_x, _place_y);
        global.astar_calc_cache[_clear_cell_num + 3] = astar_get_weight(o_controller.cleangrid, _place_x, _place_y);
        var _is_place_collision = astar_get_cell(_newgrid, _place_x, _place_y) == -1;
        
        if (_is_place_collision)
            scr_collision_clear(_newgrid, _place_x, _place_y, false);
        
        _path_access = scr_grid_path_player(_newgrid, _path_final, _player_x, _player_y, (_place_x * 26) + 13, (_place_y * 26) + 13, true);
        
        if (_is_place_collision)
            scr_collision_add(_newgrid, _place_x, _place_y, 1000000, false, -4);
        
        if (_path_access)
        {
            var _check_distance = path_get_number(_path_final);
            
            if (_cell_distance == -4)
            {
                _cell_distance = _check_distance;
                _finish_x = _place_x;
                _finish_y = _place_y;
            }
            
            if (_check_distance < _cell_distance)
            {
                _cell_distance = _check_distance;
                _finish_x = _place_x;
                _finish_y = _place_y;
            }
        }
    }
    
    var _sx = _player_x;
    var _sy = _player_y;
    var _fx = (_finish_x * 26) + 13;
    var _fy = (_finish_y * 26) + 13;
    var _is_torch = instance_is(arg0, 3713);
    
    if (_is_torch)
    {
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx, _fy + 26);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx - 26, _fy + 26);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx + 26, _fy + 26);
    }
    else if (!_target_in_grid)
    {
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx, _fy);
    }
    else
    {
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx, _fy + 26);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx, _fy - 26);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx + 26, _fy);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx - 26, _fy);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx + 26, _fy + 26);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx - 26, _fy - 26);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx + 26, _fy - 26);
        _path_final = scr_path_mp_nearest(_path_final, _sx, _sy, _fx - 26, _fy + 26);
    }
    
    for (i = 0; i < _clear_cell_num; i += _clear_cell_step)
        scr_collision_add(_newgrid, global.astar_calc_cache[i], global.astar_calc_cache[i + 1], global.astar_calc_cache[i + 2], false, global.astar_calc_cache[i + 3]);
    
    var _path_len = path_get_number(_path_final);
    var i = _path_len - 1;
    var _prevx = -4;
    var _prevy = -4;
    var _from_tgrid = false;
    var _grid_solid = false;
    var _prev_grid_solid = false;
    var _erase_count = 0;
    var _added = false;
    scr_collision_clear(_newgrid, _start_x, _start_y, false);
    
    repeat (_path_len)
    {
        var _place_x = path_get_point_x(_path_final, i) div 26;
        var _place_y = path_get_point_y(_path_final, i) div 26;
        _grid_solid = astar_get_cell(_newgrid, _place_x, _place_y) == -1;
        
        if (ds_grid_get(_tgrid, _place_x, _place_y) || _grid_solid)
        {
            _prevx = path_get_point_x(_path_final, i);
            _prevy = path_get_point_y(_path_final, i);
            _from_tgrid = _grid_solid ? false : true;
            path_delete_point(_path_final, i);
            _erase_count++;
            _prev_grid_solid = _grid_solid;
        }
        else
        {
            if (_from_tgrid && !_target_in_grid)
            {
                if (_prevx != -4)
                    path_add_point(_path_final, _prevx, _prevy, 100);
            }
            
            break;
        }
        
        i--;
    }
    
    scr_collision_add(_newgrid, _start_x, _start_y, 1000000, true, -4);
    t_path = _path_final;
    return _path_final;
}

function scr_path_mp_nearest(arg0, arg1, arg2, arg3, arg4)
{
    var _path_new = path_add();
    var _access = scr_grid_path_player(o_controller.newgrid, _path_new, arg1, arg2, arg3, arg4, true);
    var _result;
    
    if (_access)
    {
        var _path_count = path_get_number(arg0);
        
        if (_path_count == 0)
        {
            _result = _path_new;
            path_delete(arg0);
        }
        else if (path_get_number(_path_new) < _path_count)
        {
            _result = _path_new;
            path_delete(arg0);
        }
        else
        {
            _result = arg0;
            path_delete(_path_new);
        }
    }
    else
    {
        _result = arg0;
        path_delete(_path_new);
    }
    
    return _result;
}
