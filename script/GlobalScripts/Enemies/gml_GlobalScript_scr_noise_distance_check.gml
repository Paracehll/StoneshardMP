function scr_noise_distance_check(arg0, arg1, arg2, arg3, arg4 = 2)
{
    global.noise_distance = 0;
    global.noise_is_barrier = false;
    global.noise_wallgrid = -4;
    global.noise_posgrid = -4;
    global.noise_cell_factor = arg4;
    
    with (o_controller)
    {
        global.noise_wallgrid = wallgrid;
        global.noise_posgrid = posgrid;
    }
    
    var _width = ds_grid_width(global.noise_wallgrid);
    var _height = ds_grid_height(global.noise_wallgrid);
    
    if (arg0 < 0 || arg1 < 0 || arg0 >= _width || arg1 >= _height || arg2 < 0 || arg3 < 0 || arg2 >= _width || arg3 >= _height)
        return 9999999;
    
    if (scr_tile_distance_xy(arg0, arg1, arg2, arg3, true) == 1)
        return 0;
    
    if (global.noise_wallgrid != -4)
        scr_raycast(arg0, arg1, arg2, arg3, raycast_callback_noise);
    
    return global.noise_distance;
}

function raycast_callback_noise(arg0, arg1)
{
    var _wall = ds_grid_get_ext(global.noise_wallgrid, arg0, arg1, undefined);
    
    if (!__is_undefined(_wall) && _wall & 4)
        global.noise_is_barrier = true;
    
    var _value = 1;
    
    if (global.noise_is_barrier)
        _value = global.noise_cell_factor;
    
    global.noise_distance += _value;
}
