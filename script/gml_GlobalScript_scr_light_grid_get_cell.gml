function scr_light_grid_get_cell(arg0, arg1, arg2 = false)
{
    if (!arg2)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    return ds_grid_get_ext(global.__light_grid_fire, arg0, arg1, 0);
}
