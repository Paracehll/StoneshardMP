event_inherited();

try
{
    if (image_index != 0)
        scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
}
catch (_error)
{
    __show_debug_message("Сould not find any instance o_controller");
}
