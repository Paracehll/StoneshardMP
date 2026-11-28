function scr_tile_distance_math(arg0, arg1)
{
    return max(1, floor(point_distance(arg0.grid_x, arg0.grid_y, arg1.grid_x, arg1.grid_y)));
}
