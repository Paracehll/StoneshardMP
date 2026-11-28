function scr_path_equal(arg0, arg1, arg2, arg3, arg4, arg5 = 5376)
{
    var f_path = path_add();
    var s_path = path_add();
    var first_in_grid = false;
    var second_in_grid = false;
    var is_true = false;
    
    if (!instance_exists(arg5))
        return false;
    
    if (!instance_exists(arg4))
        return false;
    
    if (arg4.in_grid)
    {
        first_in_grid = astar_get_cell(o_controller.newgrid, arg0, arg1) == -1;
        second_in_grid = astar_get_cell(o_controller.newgrid, arg2, arg3) == -1;
        
        if (first_in_grid)
            scr_collision_clear(o_controller.newgrid, arg0, arg1, false);
        
        if (second_in_grid)
            scr_collision_clear(o_controller.newgrid, arg2, arg3, false);
    }
    
    scr_selfcell_swap(0);
    astar_grid_path(o_controller.newgrid, f_path, arg5.x, arg5.y, (arg0 * 26) + 13, (arg1 * 26) + 13, 1, 0);
    astar_grid_path(o_controller.newgrid, s_path, arg5.x, arg5.y, (arg2 * 26) + 13, (arg3 * 26) + 13, 1, 0);
    var _f_len = path_get_length(f_path);
    var _s_len = path_get_length(s_path);
    
    if (_f_len && _s_len)
    {
        if (_f_len > _s_len)
            is_true = true;
    }
    
    if (first_in_grid)
        scr_collision_add(o_controller.newgrid, arg0, arg1, 1000000, -4);
    
    if (second_in_grid)
        scr_collision_add(o_controller.newgrid, arg2, arg3, 1000000, -4);
    
    scr_selfcell_swap(1);
    path_delete(f_path);
    path_delete(s_path);
    return is_true;
}
