function astar_clear_all(arg0)
{
    ds_grid_clear(arg0.grid, arg0.default_value);
    buffer_fill(arg0.buff_grid, 0, buffer_u32, arg0.default_value, arg0.buff_grid_size);
}
