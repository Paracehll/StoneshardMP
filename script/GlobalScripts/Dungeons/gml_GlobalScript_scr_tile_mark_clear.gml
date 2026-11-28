function scr_tile_mark_clear()
{
    if (scr_tile_mark_get_instance(grid_x, grid_y) == id)
    {
        ds_grid_set_ext(o_controller.markgrid, grid_x, grid_y, -4);
        
        if (instance_exists(prev_tile_mark))
        {
            prev_tile_mark.tile_grid_marked = false;
            ds_grid_set_ext(o_controller.markgrid, grid_x, grid_y, prev_tile_mark);
        }
    }
}
