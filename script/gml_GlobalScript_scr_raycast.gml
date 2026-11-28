function scr_raycast(arg0, arg1, arg2, arg3, arg4)
{
    var dx = arg2 - arg0;
    var dy = arg3 - arg1;
    var sx = sign(dx);
    var sy = sign(dy);
    dx = abs(dx);
    dy = abs(dy);
    var d = max(dx, dy);
    var r = d / 2;
    var b = 1;
    
    if (dx > dy)
    {
        arg0 += sx;
        r += dy;
        
        if (r >= dx)
        {
            arg1 += sy;
            r -= dx;
        }
        
        for (var i = 0; i < (d - 1); i++)
        {
            arg4(arg0, arg1);
            arg0 += sx;
            r += dy;
            
            if (r >= dx)
            {
                arg1 += sy;
                r -= dx;
            }
        }
    }
    else
    {
        arg1 += sy;
        r += dx;
        
        if (r >= dy)
        {
            arg0 += sx;
            r -= dy;
        }
        
        for (var i = 0; i < (d - 1); i++)
        {
            arg4(arg0, arg1);
            arg1 += sy;
            r += dx;
            
            if (r >= dy)
            {
                arg0 += sx;
                r -= dy;
            }
        }
    }
}
