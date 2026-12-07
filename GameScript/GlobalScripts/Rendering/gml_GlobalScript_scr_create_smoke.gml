function scr_create_smoke(arg0, arg1 = 5376, arg2 = 25.132741228718345, arg3 = 1, arg4 = true)
{
    return scr_create_smoke_new(arg0, arg1, arg2);
    var _smokeArray = [];
    var _xx = scr_round_cell(x) + 13;
    var _yy = scr_round_cell(y) + 13;
    var _grid_x = _xx div 26;
    var _grid_y = _yy div 26;
    var _is_door_in_center = false;
    var _door_in_center = -4;
    var _door_losgrid_value;
    
    if (arg4)
    {
        with (o_controller)
        {
            _door_in_center = ds_grid_get_ext(posgrid, _grid_x, _grid_y, -4);
            
            with (_door_in_center)
            {
                if (object_is_ancestor(object_index, o_door_parent))
                {
                    _is_door_in_center = true;
                    _door_losgrid_value = ds_grid_get_ext(other.wallgrid, _grid_x, _grid_y div 26);
                    ds_grid_set_ext(other.wallgrid, _grid_x, _grid_y, 0);
                }
            }
        }
    }
    
    if (!instance_exists(o_smoke_everyturn_event_controller))
        instance_create_depth(_xx, _yy, 0, o_smoke_everyturn_event_controller);
    
    var i = -arg3;
    
    while (i <= arg3)
    {
        var j = -arg3;
        
        while (j <= arg3)
        {
            var _cx = _xx + (26 * i);
            var _cy = _yy + (26 * j);
            var _distance = (point_distance(_xx, _yy, _cx, _cy) / 26) - 0.5;
            
            if (_distance <= arg3)
            {
                var _raycast_allow = scr_point_visibility(_xx, _yy, _cx, _cy);
                
                if (!((position_meeting(_cx, _cy, o_wall_parent) && scr_pat_prototype(_cx, _cy, 0, 0)) || ds_grid_get_ext(o_controller.wallgrid, _cx div 26, _cy div 26) || !_raycast_allow))
                {
                    with (instance_create_depth(_cx, _cy, 0, arg0))
                    {
                        owner = arg1;
                        duration += irandom_range(0, 2);
                        activation_duration = _distance + 1;
                        
                        if (activation_duration == 0)
                            event_user(0);
                        
                        _smokeArray[array_length(_smokeArray)] = id;
                        arg2--;
                    }
                }
            }
            
            if (arg2 <= 0)
                break;
            
            j += 1;
        }
        
        i += 1;
    }
    
    if (arg2 > 0 && arg3 < 6)
        scr_create_smoke(arg0, arg1, arg2, arg3 + 1, false);
    
    if (arg4 && _is_door_in_center)
    {
        with (o_controller)
            ds_grid_set_ext(wallgrid, _grid_x, _grid_y, _door_losgrid_value);
    }
    
    return _smokeArray;
}
