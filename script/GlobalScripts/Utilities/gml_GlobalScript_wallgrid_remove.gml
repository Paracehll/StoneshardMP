function wallgrid_remove(arg0, arg1, arg2, arg3 = true)
{
    arg0 = math_floor(arg0);
    arg1 = math_floor(arg1);
    
    with (o_controller)
    {
        if (arg3)
        {
            if (arg0 < 0 || arg1 < 0 || arg0 >= ds_grid_width(wallgrid) || arg1 >= ds_grid_height(wallgrid))
                exit;
        }
        
        ds_grid_set(wallgrid, arg0, arg1, ds_grid_get(wallgrid, arg0, arg1) & ~arg2);
    }
}
