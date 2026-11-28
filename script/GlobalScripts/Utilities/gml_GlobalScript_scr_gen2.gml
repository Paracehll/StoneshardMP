function scr_gen2(arg0, arg1, arg2, arg3)
{
    if (arg0 > 2)
    {
        if (arg1 > 2)
        {
            if (scr_chance_value(arg2, 1))
            {
                part_tile_array[arg0 - 1][arg1] = choose(1, 1);
                part_tile_array[arg0 - 1][arg1 - 1] = choose(1, 1);
                part_tile_array[arg0][arg1 - 1] = choose(1, 1);
                part_tile_array[arg0][arg1] = choose(1, 1);
                scr_gen2(arg0 + choose(0, 1, -1), arg1 + choose(0, 1, -1), arg2 / arg3, arg3);
            }
        }
    }
}
