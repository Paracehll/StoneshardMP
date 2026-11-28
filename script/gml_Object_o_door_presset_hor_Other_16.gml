if (instance_exists(o_controller))
{
    if (is_see_blocked)
    {
        wallgrid_add(x / 26, (y / 26) - 1, 1);
        wallgrid_add(x / 26, y / 26, 1);
        size = "large";
        mask_index = s_door_hor_closed;
    }
    else
    {
        wallgrid_remove(x / 26, (y / 26) - 1, 1);
        wallgrid_remove(x / 26, y / 26, 1);
        size = "tiny";
        mask_index = s_door_hor;
    }
}
