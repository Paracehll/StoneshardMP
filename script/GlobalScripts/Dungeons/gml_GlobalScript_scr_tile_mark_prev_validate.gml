function scr_tile_mark_prev_validate()
{
    prev_tile_mark = -4;
    
    if (instance_exists(o_controller))
    {
        prev_tile_mark = scr_tile_mark_get_instance(grid_x, grid_y);
        ds_grid_set_ext(o_controller.markgrid, grid_x, grid_y, id);
    }
}
