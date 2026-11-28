function astar_xadd_cell(arg0, arg1, arg2, arg3, arg4 = 1000000, arg5 = true)
{
    with (arg0)
    {
        if (ds_grid_get(grid, arg1, arg2) != arg4)
            astar_add_cell(arg0, arg1, arg2, arg3, arg5);
        else if (arg5 && arg3 != 1000000)
            ds_grid_set(weight_grid, arg1, arg2, arg3);
    }
}
