function astar_add_instances(arg0, arg1, arg2, arg3 = 1000000)
{
    with (arg1)
    {
        var sx = floor((bbox_left - arg0.left) / arg0.cell_width);
        var fx = floor((bbox_right - arg0.left) / arg0.cell_width);
        var sy = floor((bbox_top - arg0.top) / arg0.cell_height);
        var fy = floor((bbox_bottom - arg0.top) / arg0.cell_height);
        
        if (!arg2)
        {
            ds_grid_set_region(arg0.grid, sx, sy, fx, fy, arg3);
            sx = clamp(sx, 0, arg0.width - 1);
            fx = clamp(fx, 0, arg0.width - 1);
            sy = clamp(sy, 0, arg0.height - 1);
            fy = clamp(fy, 0, arg0.height - 1);
            
            for (var i = sx; i <= fx; i++)
            {
                for (var j = sy; j <= fy; j++)
                {
                    var _offset = (j * arg0.width * 4) + (i * 4);
                    buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg3);
                }
            }
        }
        else
        {
            sx = clamp(sx, 0, arg0.width - 1);
            fx = clamp(fx, 0, arg0.width - 1);
            sy = clamp(sy, 0, arg0.height - 1);
            fy = clamp(fy, 0, arg0.height - 1);
            
            for (var i = sx; i <= fx; i++)
            {
                for (var j = sy; j <= fy; j++)
                {
                    if (ds_grid_get(arg0.grid, i, j) == arg3)
                        continue;
                    
                    if (collision_rectangle(arg0.left + (i * arg0.cell_width), arg0.top + (j * arg0.cell_height), arg0.left + ((i + 1) * arg0.cell_width), arg0.top + ((j + 1) * arg0.cell_height), id, true, false))
                    {
                        ds_grid_set(arg0.grid, i, j, arg3);
                        var _offset = (j * arg0.width * 4) + (i * 4);
                        buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg3);
                    }
                }
            }
        }
    }
}
