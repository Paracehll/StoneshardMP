function scr_subtile_fill(arg0, arg1, arg2, arg3)
{
    if (arg0 > 0 && arg1 > 0)
    {
        if (scr_chance_value(arg2, 1))
        {
            var a = 1;
            part_tile_array[arg0 - 1][arg1] = min(subground_tile_array[arg0 - 1][arg1], a);
            part_tile_array[arg0 - 1][arg1 - 1] = min(subground_tile_array[arg0 - 1][arg1 - 1], a);
            part_tile_array[arg0][arg1 - 1] = min(subground_tile_array[arg0][arg1 - 1], a);
            part_tile_array[arg0][arg1] = min(subground_tile_array[arg0][arg1], a);
            scr_subtile_fill(arg0 + choose(0, 1, -1), arg1 + choose(0, 1, -1), arg2 / arg3, arg3);
        }
    }
}
