function scr_path_to_point(arg0, arg1, arg2, arg3 = astar_grid_path)
{
    if (!instance_exists(arg2))
        return -4;
    
    var grid = astar_get_cell(o_controller.newgrid, arg0 div 26, arg1 div 26);
    
    if (grid == -1)
        scr_collision_clear(o_controller.newgrid, arg0 div 26, arg1 div 26, false);
    
    var _tpath = path_add();
    scr_selfcell_swap(0, arg2);
    var _xx = ((arg0 div 26) * 26) + 13;
    var _yy = ((arg1 div 26) * 26) + 13;
    var access = astar_grid_path(o_controller.newgrid, _tpath, arg2.x, arg2.y, _xx, _yy, 1);
    scr_selfcell_swap(1, arg2);
    
    if (grid == -1)
        scr_collision_add(o_controller.newgrid, arg0 div 26, arg1 div 26, 1000000, true, -4);
    
    if (access)
        return _tpath;
    
    return -4;
}
