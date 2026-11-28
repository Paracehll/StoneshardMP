function scr_door_grids_close()
{
    if (verticalDoor)
    {
        if (isDoubleDoor)
        {
            scr_collision_add(o_controller.newgrid, gridX + 1, gridY);
            scr_collision_add(o_controller.newgrid, gridX, gridY);
            scr_door_grid_add(gridX + 1, gridY);
            scr_door_grid_add(gridX, gridY);
            scr_door_grid_add(gridX - 1, gridY);
            scr_door_grid_add(gridX + 2, gridY);
        }
        else
        {
            scr_collision_add(o_controller.newgrid, gridX, gridY);
            scr_door_grid_add(gridX, gridY);
            scr_door_grid_add(gridX - 1, gridY);
            scr_door_grid_add(gridX + 1, gridY);
        }
    }
    else if (isDoubleDoor)
    {
        scr_collision_add(o_controller.newgrid, gridX, gridY);
        scr_collision_add(o_controller.newgrid, gridX, gridY + 1);
        scr_door_grid_add(gridX, gridY);
        scr_door_grid_add(gridX, gridY + 1);
    }
    else
    {
        scr_collision_add(o_controller.newgrid, gridX, gridY);
        scr_door_grid_add(gridX, gridY);
    }
}
