function scr_tile_mark_get_instance(arg0, arg1, arg2 = true)
{
    if (!arg2)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    with (o_controller)
        return ds_grid_get_ext(markgrid, arg0, arg1, -4);
    
    return -4;
}
