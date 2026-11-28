function scr_enemy_poly_cell_near(arg0, arg1, arg2, arg3 = false)
{
    var _resul = -4;
    
    if (!arg3)
    {
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
    }
    
    with (arg0)
    {
        var _cx = grid_x;
        var _cy = grid_y;
        _resul = [_cx * 26, _cy * 26];
        
        if (!is_poly_cell)
            return _resul;
        
        var _placelist_count = array_length(placelist);
        var _distance = scr_tile_distance_xy(_cx, _cy, arg1, arg2, true);
        
        for (var i = 0; i < _placelist_count; i += 2)
        {
            _cx = grid_x + placelist[i];
            _cy = grid_y + placelist[i + 1];
            var _distance_check = scr_tile_distance_xy(_cx, _cy, arg1, arg2, true);
            
            if (_distance_check < _distance)
            {
                _distance = _distance_check;
                _resul[0] = _cx * 26;
                _resul[1] = _cy * 26;
            }
        }
    }
    
    return _resul;
}
