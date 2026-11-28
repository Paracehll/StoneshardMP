if (is_lock)
{
    scr_collision_add(o_controller.newgrid, grid_x, grid_y);
    wallgrid_add(grid_x, grid_y, 1);
}
else
{
    scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
    wallgrid_remove(grid_x, grid_y, 1);
}

with (o_fogrender)
    event_user(2);
