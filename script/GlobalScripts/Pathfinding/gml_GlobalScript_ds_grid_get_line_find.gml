function ds_grid_get_line_find(arg0, arg1, arg2, arg3, arg4)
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
    
    for (var a = x0; a <= x1; a += 1)
    {
        result[0] = a;
        result[1] = ty;
        
        if (steep)
        {
            if (ds_grid_get_ext(grid, ty, a))
            {
                result[0] = ty;
                result[1] = a;
                return result;
            }
        }
        else if (ds_grid_get_ext(grid, ty, a))
        {
            result[0] = a;
            result[1] = ty;
            return result;
        }
        
        error -= deltay;
        
        if (error < 0)
        {
            ty += ystep;
            error += deltax;
        }
    }
    
    var result;
    result[0] = x1;
    result[1] = y1;
    return result;
}
