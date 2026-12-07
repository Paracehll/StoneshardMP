function scr_get_back_tiles(arg0, arg1, arg2, arg3 = false, arg4 = false)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return [x, y];
    
    arg2 = max(1, arg2);
    var _owner_x = arg0.x;
    var _owner_y = arg0.y;
    var _target_x = arg1.x;
    var _target_y = arg1.y;
    var _central_point = scr_side_point_target(_owner_x, _owner_y, _target_x, _target_y);
    var _xx, _yy;
    
    repeat (arg2)
    {
        if (!arg3)
        {
            _xx = _owner_x + (_central_point[0] * arg2);
            _yy = _owner_y + (_central_point[1] * arg2);
        }
        else
        {
            _xx = _owner_x - (_central_point[0] * arg2);
            _yy = _owner_y - (_central_point[1] * arg2);
        }
        
        if (!scr_check_collision_not_enemy_around(_xx, _yy))
        {
            var _is_cell_free = true;
            
            with (arg0)
            {
                if (variable_instance_exists(id, "placelist"))
                {
                    var _placelist_count = array_length(placelist);
                    
                    for (var i = 0; i < _placelist_count; i += 2)
                    {
                        var _x = _xx + (placelist[i] * 26);
                        var _y = _yy + (placelist[i + 1] * 26);
                        
                        if (scr_tile_get_instance(_x, _y, 0, 0))
                            _is_cell_free = false;
                    }
                }
            }
            
            if (_is_cell_free && arg4)
            {
                if (scr_enemy_tile_is_trap(_xx, _yy))
                    _is_cell_free = false;
            }
            
            if (_is_cell_free)
                return [_xx, _yy];
        }
        
        arg2--;
    }
    
    var _shift = 45;
    
    repeat (2)
    {
        var _angle = (((point_direction(_xx, _yy, _owner_x, _owner_y) div 45) * 45) - 180) + _shift;
        
        if (!arg3)
        {
            _xx = scr_round_cell(_owner_x + lengthdir_x(26, _angle)) + 13;
            _yy = scr_round_cell(_owner_y + lengthdir_y(26, _angle)) + 13;
        }
        else
        {
            _xx = scr_round_cell(_owner_x - lengthdir_x(26, _angle)) + 13;
            _yy = scr_round_cell(_owner_y - lengthdir_y(26, _angle)) + 13;
        }
        
        if (!scr_check_collision_not_enemy_around(_xx, _yy))
        {
            var _is_cell_free = true;
            
            with (arg0)
            {
                if (variable_instance_exists(id, "placelist"))
                {
                    var _placelist_count = array_length(placelist);
                    
                    for (var i = 0; i < _placelist_count; i += 2)
                    {
                        var _x = _xx + (placelist[i] * 26);
                        var _y = _yy + (placelist[i + 1] * 26);
                        
                        if (scr_tile_get_instance(_x, _y, 0, 0))
                            _is_cell_free = false;
                    }
                }
            }
            
            if (_is_cell_free && arg4)
            {
                if (scr_enemy_tile_is_trap(_xx, _yy))
                    _is_cell_free = false;
            }
            
            if (_is_cell_free)
                return [_xx, _yy];
        }
        
        _shift = -45;
    }
    
    return [_owner_x, _owner_y];
}
