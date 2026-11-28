function scr_door_grid_remove(arg0, arg1)
{
    if (is_vision_blocking)
    {
        wallgrid_remove(arg0, arg1, 2);
        wallgrid_remove(arg0, arg1, 1);
        wallgrid_remove(arg0, arg1, 5);
    }
}
