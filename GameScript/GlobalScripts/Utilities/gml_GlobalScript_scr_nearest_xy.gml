function scr_nearest_xy()
{
    var _owner = argument[0];
    var _x = argument[1];
    var _y = argument[2];
    var _tx = argument[3];
    var _ty = argument[4];
    var _min_dist = scr_tile_distance_xy(_x, _y, _tx, _ty);
    var _min_array = [_x, _y];
    
    with (_owner)
    {
        var _count = array_length(placelist);
        
        for (var i = 0; i < _count; i += 2)
        {
            var _xx = _x + (placelist[i] * 26);
            var _yy = _y + (placelist[i + 1] * 26);
            var _distance = scr_tile_distance_xy(_xx, _yy, _tx, _ty);
            
            if (_distance < _min_dist)
            {
                _min_dist = _distance;
                _min_array = [_xx, _yy];
            }
        }
    }
    
    return _min_array;
}
