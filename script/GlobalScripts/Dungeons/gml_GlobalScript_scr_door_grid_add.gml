function scr_door_grid_add(arg0, arg1)
{
    if (is_vision_blocking)
    {
        wallgrid_add(arg0, arg1, 2);
        wallgrid_add(arg0, arg1, 1);
        wallgrid_add(arg0, arg1, 5);
    }
}
