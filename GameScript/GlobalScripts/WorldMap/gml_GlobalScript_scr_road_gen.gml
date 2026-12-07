function scr_road_gen(arg0)
{
    var path1 = path_add();
    
    with (arg0)
        mp_grid_path(o_controller.grid, path1, x, y + 26, x + 26, room_height - 26, 0);
    
    for (i = 0; i < path_get_number(path1); i++)
    {
        var xx = path_get_point_x(path1, i) / 26;
        var yy = path_get_point_y(path1, i) / 26;
        part_tile_array[xx][yy] = 1;
        
        with (o_oak)
        {
            if (point_distance(xx * 26, yy * 26, x, y) < 52)
                instance_destroy();
        }
    }
}
