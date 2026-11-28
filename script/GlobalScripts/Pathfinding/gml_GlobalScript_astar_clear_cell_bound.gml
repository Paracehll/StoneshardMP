function astar_clear_cell_bound(arg0, arg1, arg2)
{
    if (arg1 >= arg0.left && arg2 >= arg0.top && arg1 < ((arg0.left + arg0.width) - 1) && arg2 < ((arg0.top + arg0.height) - 1))
        scr_collision_clear(arg0, arg1, arg2);
}
