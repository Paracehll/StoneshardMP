function scr_door_grids_open()
{
    if (verticalDoor)
    {
        if (isDoubleDoor)
        {
            scr_collision_clear(o_controller.newgrid, gridX + 1, gridY);
            scr_collision_clear(o_controller.newgrid, gridX, gridY);
            scr_door_grid_remove(gridX + 1, gridY);
            scr_door_grid_remove(gridX, gridY);
            scr_door_grid_remove(gridX + 1, gridY - 1);
            scr_door_grid_remove(gridX, gridY - 1);
        }
        else
        {
            scr_collision_clear(o_controller.newgrid, gridX, gridY);
            scr_door_grid_remove(gridX, gridY);
        }
    }
    else if (isDoubleDoor)
    {
        scr_collision_clear(o_controller.newgrid, gridX, gridY);
        scr_collision_clear(o_controller.newgrid, gridX, gridY + 1);
        scr_door_grid_remove(gridX, gridY);
        scr_door_grid_remove(gridX, gridY + 1);
    }
    else
    {
        scr_collision_clear(o_controller.newgrid, gridX, gridY);
        scr_door_grid_remove(gridX, gridY);
    }
}
