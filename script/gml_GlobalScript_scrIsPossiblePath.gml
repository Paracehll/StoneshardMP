function scrIsPossiblePath(arg0, arg1, arg2, arg3, arg4 = true)
{
    var _astar_grid = o_controller.newgrid;
    
    if (arg4)
    {
        arg0 = (arg0 * 26) + 13;
        arg1 = (arg1 * 26) + 13;
        arg2 = (arg2 * 26) + 13;
        arg3 = (arg3 * 26) + 13;
    }
    
    var _resul = false;
    _resul = astar_grid_path(_astar_grid, _astar_grid.temp_path, arg0, arg1, arg2, arg3, true);
    return _resul;
}
