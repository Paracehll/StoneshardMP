with (o_interactive_stuff)
{
    if (scr_is_can_broke())
        scr_collision_add_stuff(o_controller.newgrid, x / 26, y / 26);
    else
        scr_collision_add(o_controller.newgrid, x / 26, y / 26);
}

grid_lock = false;
final_generation = true;

with (o_wall)
{
    if (edge_draw)
        wallgrid_add(x / 26, (y / 26) - 1, 1);
    
    wallgrid_add(x / 26, y / 26, 1);
}

with (o_door)
    wallgrid_add(x / 26, y / 26, 1);
