function scr_path_filter_simple(arg0, arg1, arg2, arg3, arg4 = 5376, arg5 = 2)
{
    var interract = false;
    var _path = path_add();
    scr_selfcell_swap(0, arg4);
    
    if (scr_is_ground(arg2, arg3) == -1)
        return false;
    
    var _instance = scr_tile_get_instance(arg2, arg3);
    var _instance_x = arg2;
    var _instance_y = arg3;
    
    if (_instance && object_is_ancestor(_instance.object_index, o_unit))
    {
        if (_instance.is_poly_cell)
        {
            var _array = scr_enemy_poly_cell_near(_instance, arg2, arg3);
            
            if (is_array(_array))
            {
                _instance_x = _array[0];
                _instance_y = _array[1];
            }
        }
    }
    
    if (astar_grid_path_skill(o_controller.newgrid, _path, arg0, arg1, _instance_x, _instance_y, 1))
    {
        if (path_get_number(_path) <= (arg5 + 1))
            interract = true;
    }
    else
    {
        interract = false;
    }
    
    path_delete(_path);
    scr_selfcell_swap(1, arg4);
    return interract;
}
