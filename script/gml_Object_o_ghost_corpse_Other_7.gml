if (is_delete)
{
    instance_destroy();
}
else
{
    image_speed = 0;
    image_index = image_number - 1;
    scr_collision_add(o_controller.newgrid, x / 26, y / 26);
}
