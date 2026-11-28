function scr_tile_distance(arg0, arg1, arg2 = 1000)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return arg2;
    
    return max(abs(arg0.grid_x - arg1.grid_x), abs(arg0.grid_y - arg1.grid_y));
}

function scr_tile_distance_fast(arg0, arg1)
{
    return max(abs(arg0.grid_x - arg1.grid_x), abs(arg0.grid_y - arg1.grid_y));
}
