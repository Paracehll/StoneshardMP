function scr_tile_validate(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = false)
{
    if (!arg6)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    if (arg2)
    {
        if (astar_get_cell(o_controller.newgrid, arg0, arg1) == -1)
            return false;
    }
    
    with (ds_grid_get_ext(o_controller.posgrid, arg0, arg1))
    {
        if (arg3)
        {
        }
    }
    
    return true;
}
