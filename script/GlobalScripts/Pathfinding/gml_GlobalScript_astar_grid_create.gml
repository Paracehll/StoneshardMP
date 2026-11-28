function astar_grid_create(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 2)
{
    arg2 = ceil(arg2);
    arg3 = ceil(arg3);
    var astar_grid = 
    {
        name: "unnamed",
        grid: __dsDebuggerGridCreate(arg2, arg3),
        weight_grid: __dsDebuggerGridCreate(arg2, arg3),
        temp_grid: __dsDebuggerGridCreate(arg2, arg3),
        came_from_x: __dsDebuggerGridCreate(arg2, arg3),
        came_from_y: __dsDebuggerGridCreate(arg2, arg3),
        cost_so_far: __dsDebuggerGridCreate(arg2, arg3),
        queue: ds_priority_create(),
        width: arg2,
        height: arg3,
        cell_width: arg4,
        cell_height: arg5,
        left: arg0,
        top: arg1,
        path_cost: 0,
        default_value: arg6,
        buff_grid_size: 0,
        buff_grid: -4,
        buff_path: -4,
        buff_grid_ptr: -4,
        buff_path_ptr: -4,
        temp_spatial_hash: {},
        temp_path: path_add()
    };
    astar_grid.buff_grid_size = arg2 * arg3 * 4;
    astar_grid.buff_grid = buffer_create(astar_grid.buff_grid_size, buffer_fixed, 4);
    astar_grid.buff_path = buffer_create(512000, buffer_fixed, 4);
    buffer_fill(astar_grid.buff_grid, 0, buffer_u32, arg6, astar_grid.buff_grid_size);
    buffer_fill(astar_grid.buff_path, 0, buffer_u32, 0, 512000);
    astar_grid.buff_grid_ptr = buffer_get_address(astar_grid.buff_grid);
    astar_grid.buff_path_ptr = buffer_get_address(astar_grid.buff_path);
    ds_grid_clear(astar_grid.weight_grid, 0);
    ds_grid_clear(astar_grid.grid, arg6);
    return astar_grid;
}
