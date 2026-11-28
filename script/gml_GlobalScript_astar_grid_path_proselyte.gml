function astar_grid_path_proselyte(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7 = false)
{
    var _unit_data = global.astar_type_unit_data;
    global.astar_type_unit_data = global.astar_type_unit_data_proselyte;
    var _result = astar_grid_path_mask(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
    global.astar_type_unit_data = _unit_data;
    return _result;
}
