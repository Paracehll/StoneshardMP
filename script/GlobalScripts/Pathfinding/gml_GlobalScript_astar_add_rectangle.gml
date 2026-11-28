function astar_add_rectangle(arg0, arg1, arg2, arg3, arg4, arg5 = 1000000, arg6 = false, arg7 = true)
{
    var _sx = min(arg1, arg3);
    var _sy = min(arg2, arg4);
    var _fx = max(arg1, arg3);
    var _fy = max(arg2, arg4);
    
    with (arg0)
    {
        if (arg6)
        {
            _sx -= floor(left / cell_width);
            _fx -= floor(left / cell_width);
            _sy -= floor(top / cell_height);
            _fy -= floor(top / cell_height);
        }
        else
        {
            _sx = floor((_sx - left) / cell_width);
            _fx = floor((_fx - left) / cell_width);
            _sy = floor((_sy - top) / cell_height);
            _fy = floor((_fy - top) / cell_height);
        }
        
        ds_grid_set_region(grid, _sx, _sy, _fx, _fy, arg5);
        _sx = clamp(_sx, 0, width - 1);
        _sy = clamp(_sy, 0, height - 1);
        _fx = clamp(_fx, 0, width - 1);
        _fy = clamp(_fy, 0, height - 1);
        
        for (var i = _sx; i <= _fx; i++)
        {
            for (var j = _sy; j <= _fy; j++)
            {
                var _offset = (j * width * 4) + (i * 4);
                buffer_poke(buff_grid, _offset, buffer_u32, arg5);
            }
        }
        
        if (arg5 != 1000000 && arg7)
            ds_grid_set_region(weight_grid, _sx, _sy, _fx, _fy, arg5);
    }
}
