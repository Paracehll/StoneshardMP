function scr_hoversDrawGraph(arg0, arg1, arg2, arg3 = arg2)
{
    var _iteration = array_length(arg2);
    
    if (_iteration < 1)
    {
        return 
        {
            x: arg0,
            y: arg1,
            w: 0,
            h: 0
        };
    }
    
    var _maxTime = floor(arg2[0]);
    var _minTime = floor(arg2[0]);
    var _average = 0;
    
    for (var i = 0; i < _iteration; i++)
    {
        var _time = floor(arg2[i]);
        _average += _time;
        _maxTime = (_time > _maxTime) ? floor(_time) : _maxTime;
        _minTime = (_time < _minTime) ? floor(_time) : _minTime;
    }
    
    _average = _average div _iteration;
    var _cellSize = 20;
    var _margin = 20;
    var _width = (_iteration * _cellSize) + _margin;
    var _minMax = _maxTime - _minTime;
    var _height = ((_minMax + 2) * _cellSize) + _margin;
    scr_hoversDrawBoard(arg0, arg1, _width, _height);
    
    for (var i = 0; i <= (_minMax + 2); i++)
    {
        var _x1 = arg0;
        var _x2 = (arg0 + _width) - 6;
        var _y = arg1 + (i * _cellSize);
        var _count = (_maxTime - i) + 1;
        
        if (_count < 0)
            continue;
        
        scr_drawText(_x1 - _margin - _cellSize, arg1 + (i * _cellSize), string(_count), 16777215, 0, 0, global.f_dmg, 1);
        draw_set_colour(c_gray);
        draw_set_alpha(0.2);
        draw_line_width(_x1, _y, _x2, _y, 1);
        draw_set_alpha(1);
        draw_set_colour(c_white);
    }
    
    for (var i = 0; i < (_iteration + 2); i++)
    {
        draw_set_colour(c_gray);
        draw_set_alpha(0.2);
        draw_line_width(arg0 + (i * _cellSize), arg1 + 6, arg0 + (i * _cellSize), (arg1 + _height) - 6, 1);
        draw_set_alpha(1);
        draw_set_colour(c_white);
    }
    
    for (var i = 0; i < _iteration; i++)
    {
        var _x1 = arg0 + _margin + (i * _cellSize);
        var _y1 = ((arg1 + _height) - _margin) + ((_minTime - arg2[i]) * _cellSize);
        var _y2 = 0;
        var _x2 = 0;
        
        if ((i + 1) < _iteration)
        {
            _y2 = ((arg1 + _height) - _margin) + ((_minTime - arg2[i + 1]) * _cellSize);
            _x2 = arg0 + _margin + ((i + 1) * _cellSize);
        }
        else
        {
            _y2 = _y1;
            _x2 = _x1;
        }
        
        draw_set_colour(c_red);
        draw_line_width(_x1, _y1, _x2, _y2, 2);
        draw_circle(_x1, _y1, 4, false);
        draw_circle(_x2, _y2, 4, false);
        draw_set_colour(c_white);
        
        if (!__is_undefined(arg3))
        {
            if (array_length(arg3) > i)
            {
                if (point_distance(_x1, _y1, device_mouse_x_to_gui(0), device_mouse_y_to_gui(0)) <= (_cellSize div 2))
                {
                    scr_drawText(_x1, _y1 - 25, string(arg3[i]), 16777215, 1, 0, global.f_dmg, 1);
                    var _clr = 8421504;
                    draw_circle_color(_x1, _y1, 2, _clr, _clr, false);
                }
            }
        }
    }
    
    scr_drawText(arg0, arg1 + _height + _cellSize, "iteration: " + string(_iteration), 16777215, 0, 0, global.f_dmg, 1);
    scr_drawText(arg0, arg1 + _height + (_cellSize * 2), "max: " + string(_maxTime), 16777215, 0, 0, global.f_dmg, 1);
    scr_drawText(arg0, arg1 + _height + (_cellSize * 3), "min: " + string(_minTime), 16777215, 0, 0, global.f_dmg, 1);
    scr_drawText(arg0, arg1 + _height + (_cellSize * 4), "average: " + string(_average), 16777215, 0, 0, global.f_dmg, 1);
    return 
    {
        x: arg0,
        y: arg1,
        w: _width,
        h: _height + (_cellSize * 4)
    };
}
