function scr_can_interract_path(arg0, arg1 = id, arg2 = 1)
{
    var _poly_cell_collision_clear_enable = global.poly_cell_collision_clear_enable;
    global.poly_cell_collision_clear_enable = false;
    
    if (scr_tile_distance_min(arg1, arg0) <= 1)
        return true;
    
    var _interract = true;
    var _target_cell_is_locked = false;
    var _cell_is_locked = false;
    var _grid_x = arg0.x div 26;
    var _grid_y = arg0.y div 26;
    
    with (o_controller)
        _target_cell_is_locked = astar_get_cell(newgrid, _grid_x, _grid_y);
    
    if (_target_cell_is_locked == -1)
        scr_collision_clear(o_controller.newgrid, _grid_x, _grid_y, false);
    
    var _tpath = scr_path_to_target(arg0, arg1, astar_grid_path_skill);
    
    if (_tpath == -4)
    {
        _interract = false;
    }
    else
    {
        var _len = path_get_number(_tpath);
        
        if (_len > (arg2 + 1 + (object_is_ancestor(arg0.object_index, o_unit) && arg0.is_poly_cell)))
            _interract = false;
        
        path_delete(_tpath);
    }
    
    if (_target_cell_is_locked == -1)
        scr_collision_add(o_controller.newgrid, _grid_x, _grid_y, 1000000, true, -4);
    
    global.poly_cell_collision_clear_enable = _poly_cell_collision_clear_enable;
    return _interract;
}
