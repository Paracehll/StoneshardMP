function scr_grid_next_offset_validate(arg0, arg1, arg2, arg3, arg4 = false)
{
    var _grid = -4;
    
    with (o_controller)
        _grid = newgrid.grid;
    
    return scr_cell_validate(arg0, arg1, arg2, arg3, _grid, scr_cell_astar_validate, arg4);
}
