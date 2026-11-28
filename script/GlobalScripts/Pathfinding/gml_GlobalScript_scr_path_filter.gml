function scr_path_filter(arg0, arg1, arg2, arg3, arg4 = false, arg5 = 2, arg6 = true)
{
    var _interract = false;
    
    if (scr_is_ground(arg2, arg3) == -1)
        return false;
    
    if (arg4)
    {
        var _inst = scr_tile_get_instance(arg2, arg3, 0, 0);
        
        if (instance_exists(_inst) && object_is_ancestor(_inst.object_index, o_unit))
            return true;
    }
    else if (astar_get_weight(o_controller.newgrid, arg2 div 26, arg3 div 26) == 999)
    {
        return false;
    }
    
    _interract = scr_path_filter_simple(arg0, arg1, arg2, arg3, 5376, arg5);
    
    if (_interract && arg6)
        _interract = scr_path_raycast_filter(arg0, arg1, arg2, arg3);
    
    return _interract;
}
