function astar_clear_rectangle(arg0, arg1, arg2, arg3, arg4)
{
    var _sx = min(arg1, arg3);
    var _sy = min(arg2, arg4);
    var _fx = max(arg1, arg3);
    var _fy = max(arg2, arg4);
    _sx = floor((_sx - arg0.left) / arg0.cell_width);
    _fx = floor((_fx - arg0.left) / arg0.cell_width);
    _sy = floor((_sy - arg0.top) / arg0.cell_height);
    _fy = floor((_fy - arg0.top) / arg0.cell_height);
    ds_grid_set_region(arg0.grid, _sx, _sy, _fx, _fy, arg0.default_value);
    _sx = clamp(_sx, 0, arg0.width - 1);
    _sy = clamp(_sy, 0, arg0.height - 1);
    _fx = clamp(_fx, 0, arg0.width - 1);
    _fy = clamp(_fy, 0, arg0.height - 1);
    
    for (var i = _sx; i <= _fx; i++)
    {
        for (var j = _sy; j <= _fy; j++)
        {
            var _offset = (j * arg0.width * 4) + (i * 4);
            buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg0.default_value);
        }
    }
}
