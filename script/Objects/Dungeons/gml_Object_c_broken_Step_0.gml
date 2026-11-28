draw_x = x;
draw_y = y;
image_angle = lerp(image_angle, 0, 0.5);
diss /= 1.2;
ediss /= 1.2;

if (can_broke && HP <= 0)
{
    scr_noise_produce(scr_noise_broke_stuff(id), grid_x, grid_y);
    scr_bodypart();
    instance_destroy();
}
