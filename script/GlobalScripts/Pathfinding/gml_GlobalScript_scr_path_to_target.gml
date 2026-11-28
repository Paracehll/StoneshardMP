function scr_path_to_target(arg0, arg1, arg2 = astar_grid_path)
{
    if (!instance_exists(arg0))
        return 0;
    
    var _target_x = arg0.x;
    var _target_y = arg0.y;
    
    if (object_is_ancestor(arg0.object_index, o_unit))
    {
        if (arg0.is_poly_cell)
        {
            var _array = scr_enemy_poly_cell_near(arg0, arg1.x, arg1.y);
            
            if (is_array(_array))
            {
                _target_x = _array[0];
                _target_y = _array[1];
            }
        }
    }
    
    var _target_grid_x = _target_x div 26;
    var _target_grid_y = _target_y div 26;
    var _grid = astar_get_cell(o_controller.newgrid, _target_grid_x, _target_grid_y);
    
    if (_grid == -1)
        scr_collision_clear(o_controller.newgrid, _target_grid_x, _target_grid_y, false);
    
    var _tpath = path_add();
    var _cell_is_locked = astar_get_cell(o_controller.newgrid, arg1.x div 26, arg1.y div 26);
    scr_selfcell_swap(0, arg1);
    var _xx = (_target_grid_x * 26) + 13;
    var _yy = (_target_grid_y * 26) + 13;
    var _access = arg2(o_controller.newgrid, _tpath, arg1.x, arg1.y, _xx, _yy, 1);
    
    if (_cell_is_locked == -1)
        scr_selfcell_swap(1, arg1);
    
    if (_grid == -1)
        scr_collision_add(o_controller.newgrid, _target_grid_x, _target_grid_y, 1000000, true, -4);
    
    if (_access)
        return _tpath;
    
    return -4;
}
