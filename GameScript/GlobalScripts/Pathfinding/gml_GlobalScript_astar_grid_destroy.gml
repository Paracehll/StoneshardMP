function astar_grid_destroy(arg0)
{
    if (arg0 == -4)
        return -4;
    
    buffer_delete(arg0.buff_grid);
    buffer_delete(arg0.buff_path);
    __dsDebuggerGridDestroy(arg0.grid);
    __dsDebuggerGridDestroy(arg0.came_from_x);
    __dsDebuggerGridDestroy(arg0.came_from_y);
    __dsDebuggerGridDestroy(arg0.cost_so_far);
    __dsDebuggerGridDestroy(arg0.weight_grid);
    __dsDebuggerGridDestroy(arg0.temp_grid);
    ds_priority_destroy(arg0.queue);
    path_delete(arg0.temp_path);
    return -4;
}
