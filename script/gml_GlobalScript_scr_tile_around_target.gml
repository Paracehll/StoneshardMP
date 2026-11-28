function scr_tile_around_target(arg0, arg1 = 1, arg2 = 1, arg3 = true, arg4 = false, arg5 = false, arg6 = false, arg7 = false, arg8 = false, arg9 = -1, arg10 = false)
{
    if (arg9 == -1)
        arg9 = arg1;
    
    var _copy_mass = [];
    
    if (!instance_exists(arg0))
        return _copy_mass;
    
    var _points_array = 0;
    var _k = 0;
    var i = -arg1;
    
    while (i <= arg1)
    {
        var j = -arg1;
        
        for (; j <= arg1; j++)
        {
            if (i == 0 && j == 0)
                continue;
            
            if (arg7)
            {
                var dist = max(abs(i), abs(j));
                
                if (dist < arg9)
                    continue;
            }
            
            var _x = arg0.x + (26 * i);
            var _y = arg0.y + (26 * j);
            var _grid_x = _x div 26;
            var _grid_y = _y div 26;
            
            if (!scr_tile_mark_get_instance(_grid_x, _grid_y) && (!arg3 || !scr_check_collision_not_enemy_around(_x, _y)))
            {
                var _cell_is_occupied = scr_pat_prototype(_x, _y, 0, 0);
                var _cell_has_instance = scr_tile_get_instance(_x, _y, 0, 0);
                
                if (arg6)
                {
                    _cell_is_occupied = false;
                    _cell_has_instance = false;
                    var _placelist_count = array_length(placelist);
                    
                    for (var n = 0; n < _placelist_count; n += 2)
                    {
                        var _placelist_x = placelist[n];
                        var _placelist_y = placelist[n + 1];
                        
                        if (scr_pat_prototype(_x, _y, _placelist_x, _placelist_y))
                            _cell_is_occupied = true;
                        
                        if (scr_tile_get_instance(_x, _y, _placelist_x, _placelist_y))
                            _cell_has_instance = true;
                    }
                }
                
                if (_cell_is_occupied && _cell_has_instance && !arg6 && !arg8)
                    _cell_is_occupied = false;
                
                if (arg10)
                {
                    if (!scr_enemy_line_of_sight(id, _grid_x, _grid_y, 5))
                        continue;
                }
                
                if (!_cell_is_occupied && (!_cell_has_instance || !arg3))
                {
                    if (!arg5 || !collision_point(_x, _y, o_corpse, false, false))
                    {
                        if (!arg4 || scr_enemy_line_of_sight(arg0, _grid_x, _grid_y, 5))
                        {
                            _points_array[_k] = 26 * i;
                            _points_array[_k + 1] = 26 * j;
                            _k += 2;
                        }
                    }
                }
            }
        }
        
        i++;
    }
    
    if (!is_array(_points_array))
        return _copy_mass;
    
    repeat (arg2)
    {
        var _n = irandom(_k - 2);
        
        if ((_n % 2) == 0)
            array_push(_copy_mass, _points_array[_n], _points_array[_n + 1]);
        else
            array_push(_copy_mass, _points_array[_n - 1], _points_array[_n]);
    }
    
    return _copy_mass;
}
