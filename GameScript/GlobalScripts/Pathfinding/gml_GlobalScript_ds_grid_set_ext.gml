function ds_grid_set_ext(arg0, arg1, arg2, arg3)
{
    if (arg1 > -1 && arg2 > -1 && arg1 < ds_grid_width(arg0) && arg2 < ds_grid_height(arg0))
        ds_grid_set(arg0, arg1, arg2, arg3);
}
