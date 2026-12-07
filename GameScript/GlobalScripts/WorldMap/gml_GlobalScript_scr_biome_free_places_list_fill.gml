function scr_biome_free_places_list_fill(arg0, arg1 = 2, arg2 = 0, arg3 = 0, arg4 = room_width div 26, arg5 = room_height div 26, arg6 = true)
{
    __dsDebuggerListClear(arg0);
    arg2 += arg1;
    arg3 += arg1;
    arg4 -= arg1;
    arg5 -= arg1;
    var _grid = o_controller.newgrid;
    
    for (var i = arg2; i < arg4; i++)
    {
        for (var j = arg3; j < arg5; j++)
        {
            if (arg6)
            {
                if (astar_get_cell(_grid, i, j, false) == 0 && ds_grid_get(markerCollisionGrid, i, j) == 0)
                    ds_list_add(arg0, i * 26, j * 26);
            }
            else
            {
                ds_list_add(arg0, i * 26, j * 26);
            }
        }
    }
    
    return arg0;
}
