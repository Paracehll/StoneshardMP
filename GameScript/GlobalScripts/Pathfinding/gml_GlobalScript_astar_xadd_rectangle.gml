function astar_xadd_rectangle(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 1000000, arg7 = true, arg8 = false)
{
    var _sx = min(arg1, arg3);
    var _sy = min(arg2, arg4);
    var _fx = max(arg1, arg3);
    var _fy = max(arg2, arg4);
    
    with (arg0)
    {
        if (arg8)
        {
            _sx -= floor(left / cell_width);
            _sy -= floor(top / cell_height);
            _fx -= floor(left / cell_width);
            _fy -= floor(top / cell_height);
        }
        else
        {
            _sx = floor((_sx - left) / cell_width);
            _sy = floor((_sy - top) / cell_height);
            _fx = floor((_fx - left) / cell_width);
            _fy = floor((_fy - top) / cell_height);
        }
        
        _sx = clamp(_sx, 0, width - 1);
        _sy = clamp(_sy, 0, height - 1);
        _fx = clamp(_fx, 0, width - 1);
        _fy = clamp(_fy, 0, height - 1);
        
        for (var i = _sx; i < _fx; i++)
        {
            for (var j = _sy; j < _fy; j++)
                astar_xadd_cell(arg0, i, j, arg5, arg6, arg7);
        }
    }
}
