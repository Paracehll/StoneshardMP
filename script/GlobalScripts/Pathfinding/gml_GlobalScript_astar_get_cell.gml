function astar_get_cell(arg0, arg1, arg2, arg3 = true)
{
    if (arg3)
    {
        arg1 = floor(arg1);
        arg2 = floor(arg2);
    }
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= arg0.width || arg2 >= arg0.height)
        return -1;
    
    var value = ds_grid_get(arg0.grid, arg1, arg2);
    
    if (value == 1000000 || value == undefined)
        return -1;
    
    return 0;
}
