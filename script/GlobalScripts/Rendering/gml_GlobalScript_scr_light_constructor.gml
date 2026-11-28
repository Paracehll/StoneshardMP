function scr_light_constructor(arg0, arg1, arg2 = 0, arg3 = 5290, arg4 = -1, arg5 = -1)
{
    with (instance_create_depth(arg0, arg1, arg2, arg3))
    {
        if (arg4 != -1)
            blend = arg4;
        
        if (arg5 != -1)
        {
            alpha = arg5;
            lumalpha = arg5;
        }
        
        if (arg3 == 5290)
        {
            k_size = 1;
            other.light = id;
        }
        
        var _radius = 3;
        
        if (variable_instance_exists(id, "light_radius"))
            _radius = light_radius;
        
        grid_x = x div 26;
        grid_y = y div 26;
        scr_light_grid_set(grid_x, grid_y, _radius);
        return id;
    }
}
