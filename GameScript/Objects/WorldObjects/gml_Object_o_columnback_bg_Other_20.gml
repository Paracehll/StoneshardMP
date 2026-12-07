wallgrid_add(grid_x, grid_y, 5);
instance_create_depth(grid_x * 26, grid_y * 26, depth, o_light_wall);
scr_barrier_fill_cells(0, 0);
