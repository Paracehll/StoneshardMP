depth = -y + 8;
image_speed = 0;
scr_collision_add(o_controller.newgrid, x / 26, y / 26);

repeat (1 + random(3))
{
    with (instance_create_depth(x, y, 0, o_cagepart))
    {
        direction = -45 + random_range(-20, 20);
        speed = 4 + random(9);
    }
}
