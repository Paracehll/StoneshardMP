function scr_raycast_mod(arg0, arg1, arg2, arg3, arg4, arg5 = 0, arg6 = true, arg7 = false)
{
    var _los_grid = o_controller.wallgrid;
    var _light_grid = global.__light_grid;
    
    if (arg6)
    {
        if ((arg2 < 0 || arg3 < 0 || arg2 >= ds_grid_width(_los_grid) || arg3 >= ds_grid_height(_los_grid)) || (arg0 < 0 || arg1 < 0 || arg0 >= ds_grid_width(_los_grid) || arg1 >= ds_grid_height(_los_grid)))
            return true;
    }
    
    if (arg7)
    {
        if (arg0 > arg2)
        {
            var _t = arg2;
            arg2 = arg0;
            arg0 = _t;
            _t = arg3;
            arg3 = arg1;
            arg1 = _t;
        }
    }
    
    var _dir = point_direction(arg0, arg1, arg2, arg3);
    var _dir_x = dcos(_dir);
    var _dir_y = -dsin(_dir);
    var _dx = arg2 - arg0;
    var _dy = arg3 - arg1;
    var _sx = (arg0 < arg2) ? 1 : -1;
    var _sy = (arg1 < arg3) ? 1 : -1;
    var _xnext = arg0;
    var _ynext = arg1;
    var _dist = point_distance(0, 0, _dx, _dy);
    
    while (_xnext != arg2 || _ynext != arg3)
    {
        if (arg4(_xnext div 1, _ynext div 1, _los_grid, arg5, _dir_x, _dir_y, _light_grid))
            return true;
        
        if ((abs((_dy * ((_xnext - arg0) + _sx)) - (_dx * (_ynext - arg1))) / _dist) < 0.5)
        {
            _xnext += _sx;
        }
        else if ((abs((_dy * (_xnext - arg0)) - (_dx * ((_ynext - arg1) + _sy))) / _dist) < 0.5)
        {
            _ynext += _sy;
        }
        else
        {
            _xnext += _sx;
            _ynext += _sy;
        }
    }
    
    return false;
}

global.__raycast_cache = __dsDebuggerMapCreate();

function scr_raycast_cache_get(arg0, arg1, arg2, arg3)
{
    var _final_x = round(arg2 - arg0);
    var _final_y = round(arg3 - arg1);
    var _key = string(_final_x) + "_" + string(_final_y);
    var _cache = global.__raycast_cache;
    
    if (!ds_map_exists(_cache, _key))
    {
        ds_map_set(_cache, _key, 
        {
            key: _key,
            array: scr_raycast_mod_array(0, 0, _final_x, _final_y, false, false, scr_raycast_mod_array_callback_cont)
        });
    }
    
    return ds_map_find_value(_cache, _key).array;
}

function scr_raycast_mod_prec(arg0, arg1, arg2, arg3, arg4, arg5 = 0, arg6 = true, arg7 = 1)
{
    var _los_grid = o_controller.wallgrid;
    
    if (arg6)
    {
        if ((arg2 < 0 || arg3 < 0 || arg2 >= ds_grid_width(_los_grid) || arg3 >= ds_grid_height(_los_grid)) || (arg0 < 0 || arg1 < 0 || arg0 >= ds_grid_width(_los_grid) || arg1 >= ds_grid_height(_los_grid)))
            return true;
    }
    
    arg0 += 0.5;
    arg1 += 0.5;
    arg2 += 0.5;
    arg3 += 0.5;
    var _angle = point_direction(arg0, arg1, arg2, arg3);
    var _rx = dcos(_angle);
    var _ry = -dsin(_angle);
    var _cx = arg0;
    var _cy = arg1;
    var _eps = math_get_epsilon();
    var _sx = (_rx > 0) ? 1 : -1;
    var _sy = (_ry > 0) ? 1 : -1;
    var _hround = (_sx == 1) ? ceil : floor;
    var _vround = (_sy == 1) ? ceil : floor;
    var _mode = 0;
    var _cell_x = floor(_cx);
    var _cell_y = floor(_cy);
    
    while (true)
    {
        var _hx = _hround(_cx + (_eps * _sx)) - _cx;
        var _hy = (_ry / _rx) * _hx;
        var _vy = _vround(_cy + (_eps * _sy)) - _cy;
        var _vx = (_rx / _ry) * _vy;
        var _fx = arg2 - _cx;
        var _fy = arg3 - _cy;
        
        if (point_distance(0, 0, _fx, _fy) < 1)
        {
            _cx += _fx;
            _cy += _fy;
            break;
        }
        
        var _lh = (_hx * _hx) + (_hy * _hy);
        var _lv = (_vx * _vx) + (_vy * _vy);
        var _eq = _lh == _lv;
        
        if (_lh < _lv)
        {
            _cx += _hx;
            _cy += _hy;
            _cell_x += _sx;
            
            if (_eq)
                _cell_y += _sy;
            
            _mode = 1;
        }
        else
        {
            _cx += _vx;
            _cy += _vy;
            _cell_y += _sy;
            
            if (_eq)
                _cell_x += _sx;
            
            _mode = 2;
        }
        
        if (arg4(_cell_x, _cell_y, _los_grid, arg5, _rx, _ry))
            return true;
    }
    
    return false;
}

function raycast_callback_LOS(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (arg3 & ds_grid_get(arg2, arg0, arg1))
        return true;
    
    return false;
}

function raycast_callback_astar(arg0, arg1, arg2, arg3)
{
    with (o_controller)
    {
        if (astar_get_cell(newgrid, arg0, arg1) == -1)
            return true;
    }
    
    return false;
}
