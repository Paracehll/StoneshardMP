function scr_tile_mark_weight_swap(arg0, arg1 = -1)
{
    with (arg0)
    {
        scr_collision_add(o_controller.newgrid, grid_x, grid_y, (arg1 == -1) ? tile_grid_weight : arg1, false);
        tile_grid_marked = false;
    }
}
