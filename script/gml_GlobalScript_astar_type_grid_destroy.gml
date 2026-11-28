function astar_type_grid_destroy(arg0)
{
    if (arg0 == -4)
        return -4;
    
    buffer_delete(arg0.buffer);
    return -4;
}
