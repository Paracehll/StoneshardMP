function scr_light_grid_set_disk(arg0, arg1, arg2, arg3, arg4)
{
    var _array;
    
    if (arg3 == 0)
        _array = global._circle0;
    else
        _array = scr_circle_array_get(arg3, global.__fogMaskCache);
    
    var _count = array_length(_array);
    var _width = ds_grid_width(arg0);
    var _height = ds_grid_height(arg0);
    
    for (var i = 0; i < _count; i += 2)
    {
        var _fx = arg1 + _array[i];
        var _fy = arg2 + _array[i + 1];
        
        if (_fx < 0 || _fy < 0 || _fx >= _width || _fy >= _height)
            continue;
        
        ds_grid_set(arg0, _fx, _fy, arg4);
    }
}

global._circle0 = [0, 0];
