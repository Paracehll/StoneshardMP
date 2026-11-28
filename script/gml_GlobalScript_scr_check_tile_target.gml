function scr_check_tile_target(arg0 = mouse_x, arg1 = mouse_y)
{
    var _target = scr_tile_get_instance(arg0, arg1);
    
    if (_target)
        return _target;
    
    return -4;
}
