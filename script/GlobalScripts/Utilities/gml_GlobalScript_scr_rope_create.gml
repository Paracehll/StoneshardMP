function scr_rope_create(arg0, arg1, arg2, arg3)
{
    var _rope = 
    {
        start_x: arg0,
        start_y: arg1,
        points: [],
        point_end: -4,
        point_start: -4,
        stiffness: 0.6,
        seg_len: arg3,
        damping: 0.001,
        iter_count: 2,
        gravity: 1
    };
    
    repeat (arg2)
        scr_rope_point_add(_rope);
    
    return _rope;
}

function scr_rope_point_add(arg0)
{
    with (arg0)
    {
        var _x = start_x;
        var _y = start_y;
        var _count = array_length(points);
        
        if (_count > 0)
        {
            var _end = points[_count - 1];
            _x = _end.x;
            _y = _end.y;
        }
        
        array_push(points, 
        {
            is_fixed: false,
            speed_x: 0,
            speed_y: 0,
            x: _x,
            y: _y
        });
        
        if (_count == 0)
            point_start = points[0];
        
        point_end = points[_count];
    }
}

function scr_rope_update(arg0)
{
    with (arg0)
    {
        var _gravity = gravity;
        var _count = array_length(points);
        
        for (var i = 0; i < _count; i++)
        {
            with (points[i])
            {
                if (!is_fixed)
                {
                    x += speed_x;
                    y += speed_y;
                    speed_y += _gravity;
                }
            }
        }
        
        repeat (iter_count)
        {
            for (var i = 0; i < (_count - 1); i++)
            {
                var _seg1 = points[i];
                var _seg2 = points[i + 1];
                var _delta_x = _seg2.x - _seg1.x;
                var _delta_y = _seg2.y - _seg1.y;
                var _delta_len = point_distance(0, 0, _delta_x, _delta_y);
                var _stretch = max(_delta_len - seg_len, 0);
                var _delta_nx = _delta_x;
                var _delta_ny = _delta_y;
                
                if (_delta_len > 0)
                {
                    _delta_nx /= _delta_len;
                    _delta_ny /= _delta_len;
                }
                
                var _force_x = _delta_nx * _stretch * stiffness;
                var _force_y = _delta_ny * _stretch * stiffness;
                
                if (!_seg1.is_fixed)
                {
                    _seg1.x += _force_x;
                    _seg1.y += _force_y;
                    _seg1.speed_x += _force_x;
                    _seg1.speed_y += _force_y;
                }
                
                if (!_seg2.is_fixed)
                {
                    _seg2.x -= _force_x;
                    _seg2.y -= _force_y;
                    _seg2.speed_x -= _force_x;
                    _seg2.speed_y -= _force_y;
                }
                
                var _damp_x = (_seg2.speed_x - _seg1.speed_x) * damping;
                var _damp_y = (_seg2.speed_y - _seg1.speed_y) * damping;
                _seg1.speed_x += _damp_x;
                _seg1.speed_y += _damp_y;
                _seg2.speed_x -= _damp_x;
                _seg2.speed_y -= _damp_y;
            }
        }
    }
}

function scr_rope_draw(arg0, arg1)
{
    with (arg0)
    {
        var _count = array_length(points);
        
        for (var i = 0; i < (_count - 1); i++)
        {
            var _seg1 = points[i];
            var _seg2 = points[i + 1];
            draw_line_width(_seg1.x, _seg1.y, _seg2.x, _seg2.y, arg1);
        }
    }
}
