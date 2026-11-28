function scr_grid_next_validate(arg0, arg1, arg2, arg3, arg4 = false)
{
    var _offset_x = arg2 - arg0;
    var _offset_y = arg3 - arg1;
    var _grid = -4;
    _offset_x = sign(_offset_x);
    _offset_y = sign(_offset_y);
    
    with (o_controller)
        _grid = newgrid.grid;
    
    return scr_cell_validate(arg0, arg1, _offset_x, _offset_y, _grid, scr_cell_astar_validate, arg4);
}
