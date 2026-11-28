function scr_turnallow()
{
    var _xx = argument[0];
    var _yy = argument[1];
    scr_selfcell_swap(0);
    var _path = path_add();
    var _can_move = astar_grid_path(o_controller.newgrid, _path, x, y, ((_xx div 26) * 26) + 13, ((_yy div 26) * 26) + 13, 1);
    scr_selfcell_swap(1);
    
    if (_can_move)
    {
        _xx = path_get_point_x(_path, 1);
        _yy = path_get_point_y(_path, 1);
        var _inst = scr_tile_get_instance(_xx, _yy, 0, 0);
        
        if (_inst)
        {
            if (object_is_ancestor(_inst.object_index, o_enemy))
                _can_move = false;
        }
    }
    
    if (path_exists(_path))
        path_delete(_path);
    
    return _can_move;
}
