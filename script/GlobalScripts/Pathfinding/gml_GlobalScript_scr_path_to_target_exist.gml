function scr_path_to_target_exist(arg0, arg1)
{
    if (!instance_exists(arg0))
        return 0;
    
    var _newgrid = o_controller.newgrid;
    var grid = astar_get_cell(_newgrid, arg0.x div 26, arg0.y div 26);
    
    if (grid == -1)
        scr_collision_clear(_newgrid, arg0.x div 26, arg0.y div 26, false);
    
    var _tpath = path_add();
    scr_selfcell_swap(0, arg1);
    var _xx = ((arg0.x div 26) * 26) + 13;
    var _yy = ((arg0.y div 26) * 26) + 13;
    var _access = astar_grid_path(_newgrid, _tpath, arg1.x, arg1.y, _xx, _yy, 1);
    scr_selfcell_swap(1, arg1);
    
    if (grid == -1)
        scr_collision_add(_newgrid, arg0.x div 26, arg0.y div 26, 1000000, true, -4);
    
    if (_access)
    {
        var _num = path_get_number(_tpath) - 1;
        var _x = path_get_point_x(_tpath, _num);
        var _y = path_get_point_y(_tpath, _num);
        path_delete(_tpath);
        return [_x, _y];
    }
    
    path_delete(_tpath);
}
