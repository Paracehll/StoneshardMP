function scr_enemy_range_tile_find(arg0, arg1, arg2, arg3)
{
    var _x1 = arg0.grid_x;
    var _y1 = arg0.grid_y;
    var _angle = point_direction(_x1, _y1, grid_x, grid_y);
    var _step = 16;
    var _count = 360 / _step;
    var _len = 99999;
    var _fx = _x1;
    var _fy = _y1;
    var _pass = false;
    
    repeat (_count)
    {
        var _x2 = _x1 + (dcos(_angle) * arg1);
        var _y2 = _y1 - (dsin(_angle) * arg1);
        _x2 = round(_x2);
        _y2 = round(_y2);
        var _hit = scr_raycast_collision_hit(_x1, _y1, _x2, _y2);
        
        if (_hit[2] >= arg2)
        {
            var _tpath = scr_path_to_point((_hit[0] * 26) + 13, (_hit[1] * 26) + 13, arg3);
            var _path_len = 0;
            
            if (scr_tile_distance_xy(_x2, _y2, _x1, _y1, true) >= arg1)
                continue;
            
            if (_tpath != -4)
            {
                _path_len = path_get_number(_tpath);
                
                if (_path_len < _len)
                {
                    _path_final = _tpath;
                    _len = _path_len;
                    _fx = _hit[0];
                    _fy = _hit[1];
                }
                
                path_delete(_tpath);
            }
        }
        
        _angle += _step;
    }
    
    return [_fx, _fy, _len];
}
