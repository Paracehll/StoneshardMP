function ds_grid_get_line_max(arg0, arg1, arg2, arg3, arg4)
{
    var grid = arg0;
    var x0 = round(arg1);
    var y0 = round(arg2);
    var x1 = round(arg3);
    var y1 = round(arg4);
    var steep = abs(y1 - y0) > abs(x1 - x0);
    
    if (steep)
    {
        var tmp = x0;
        x0 = y0;
        y0 = tmp;
        tmp = x1;
        x1 = y1;
        y1 = tmp;
    }
    
    if (x0 > x1)
    {
        var tmp = x0;
        x0 = x1;
        x1 = tmp;
        tmp = y0;
        y0 = y1;
        y1 = tmp;
    }
    
    var deltax = x1 - x0;
    var deltay = abs(y1 - y0);
    var error = deltax * 0.5;
    var ystep = 0;
    var ty = y0;
    
    if (y0 < y1)
        ystep = 1;
    else
        ystep = -1;
    
    var greatest;
    
    if (steep)
        greatest = ds_grid_get_ext(grid, ty, x0);
    else
        greatest = ds_grid_get_ext(grid, ty, x0);
    
    for (var a = x0; a <= x1; a += 1)
    {
        if (steep)
        {
            var result = ds_grid_get_ext(grid, ty, a);
            
            if (result > greatest)
                greatest = result;
        }
        else
        {
            var result = ds_grid_get_ext(grid, a, ty);
            
            if (result > greatest)
                greatest = result;
        }
        
        error -= deltay;
        
        if (error < 0)
        {
            ty += ystep;
            error += deltax;
        }
    }
    
    return greatest;
}
