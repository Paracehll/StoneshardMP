function scr_tile_distance_min(arg0, arg1, arg2 = false)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return 999999;
    
    var _distance_func = scr_tile_distance_xy;
    
    if (arg2)
        _distance_func = scr_tile_distance_xy_math;
    
    var _is_owner_placelist = variable_instance_exists(arg0, "placelist");
    var _is_target_placelist = variable_instance_exists(arg1, "placelist");
    var _tx = arg1.x;
    var _ty = arg1.y;
    var _ox = arg0.x;
    var _oy = arg0.y;
    var _min_dist = 0;
    
    if (_is_owner_placelist && _is_target_placelist)
    {
        var _owner_list = arg0.placelist;
        var _owner_list_length = array_length(_owner_list);
        _min_dist = _distance_func(arg0.x, arg0.y, _tx, _ty);
        
        with (arg1)
        {
            var _target_list = placelist;
            var _target_list_length = array_length(_target_list);
            
            for (var i = 0; i < _owner_list_length; i += 2)
            {
                var _ox2 = _ox + (_owner_list[i] * 26);
                var _oy2 = _oy + (_owner_list[i + 1] * 26);
                
                for (var j = 0; j < _target_list_length; j += 2)
                {
                    var _tx2 = _tx + (_target_list[j] * 26);
                    var _ty2 = _ty + (_target_list[j + 1] * 26);
                    var _distance = _distance_func(_ox2, _oy2, _tx2, _ty2);
                    _min_dist = min(_distance, _min_dist);
                }
            }
        }
    }
    else if (_is_owner_placelist || _is_target_placelist)
    {
        var _placelist_instance = arg1;
        var _x1 = _ox;
        var _y1 = _oy;
        var _x2 = _tx;
        var _y2 = _ty;
        
        if (_is_owner_placelist)
        {
            _placelist_instance = arg0;
            _x1 = _tx;
            _y1 = _ty;
            _x2 = _ox;
            _y2 = _oy;
        }
        
        _min_dist = _distance_func(_x1, _y1, _x2, _y2);
        
        with (_placelist_instance)
        {
            var _length = array_length(placelist);
            
            for (var i = 0; i < _length; i += 2)
            {
                var _xx = _x2 + (placelist[i] * 26);
                var _yy = _y2 + (placelist[i + 1] * 26);
                var _distance = _distance_func(_xx, _yy, _x1, _y1);
                _min_dist = min(_distance, _min_dist);
            }
        }
    }
    else
    {
        return _distance_func(_ox, _oy, _tx, _ty);
    }
    
    return _min_dist;
}
