function scr_flee_simple_pf(arg0, arg1 = 1.22)
{
    if (!instance_exists(arg0))
        return [x, y];
    
    var _x = arg0.x div 26;
    var _y = arg0.y div 26;
    var _start_x = x;
    var _start_y = y;
    var _angle_base = point_direction(_x * 26, _y * 26, _start_x, _start_y);
    var _angle = 0;
    var _angle_step = 10;
    var _check_length = 26 * arg1;
    var _step_count = ceil(180 / _angle_step);
    var _is_found = false;
    var _check_x, _check_y;
    
    if (flee_simple_dir_force)
    {
        _check_x = _start_x + (dcos(_angle_base) * _check_length);
        _check_y = _start_y - (dsin(_angle_base) * _check_length);
        
        if (scr_flee_simple_cell_check(_check_x, _check_y))
        {
            _is_found = true;
            flee_simple_dir_force = false;
        }
        else
        {
            _angle_base = flee_simple_dir;
        }
    }
    
    if (!_is_found)
    {
        for (var i = 0; i < _step_count; i++)
        {
            var _angle_check = _angle_base + _angle;
            _check_x = _start_x + (dcos(_angle_check) * _check_length);
            _check_y = _start_y - (dsin(_angle_check) * _check_length);
            
            if (scr_flee_simple_cell_check(_check_x, _check_y))
            {
                _is_found = true;
                
                if (i > 0)
                {
                    flee_simple_dir_force = true;
                    flee_simple_dir = _angle_check;
                }
                
                break;
            }
            
            _angle_check = _angle_base - _angle;
            _check_x = _start_x + (dcos(_angle_check) * _check_length);
            _check_y = _start_y - (dsin(_angle_check) * _check_length);
            
            if (scr_flee_simple_cell_check(_check_x, _check_y))
            {
                _is_found = true;
                
                if (i > 0)
                {
                    flee_simple_dir_force = true;
                    flee_simple_dir = _angle_check;
                }
                
                break;
            }
            
            _angle += _angle_step;
        }
    }
    
    if (_is_found)
        return [_check_x, _check_y];
    else
        return [x, y];
}

function scr_flee_simple_cell_check(arg0, arg1)
{
    var _check_x = arg0 div 26;
    var _check_y = arg1 div 26;
    var _newgrid = o_controller.newgrid;
    var _occupied = astar_get_cell(_newgrid, _check_x, _check_y) == -1;
    var _result = !_occupied;
    
    if (_occupied)
    {
        var _posgrid = o_controller.posgrid;
        var _tile = ds_grid_get_ext(_posgrid, _check_x, _check_y, -4);
        
        if (instance_exists(_tile))
        {
            if (instance_is(_tile, 9436))
                _result = true;
        }
    }
    
    return _result;
}
