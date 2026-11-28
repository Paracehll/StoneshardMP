event_inherited();
scr_tile_mark_clear();

if (is_tile_grid_region)
    scr_tile_mark_region_clear(tile_region_size);
else if (do_erase)
    scr_collision_clear(o_controller.newgrid, grid_x, grid_y, true, true);
