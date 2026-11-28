event_inherited();
image_xscale = 1;

if (is_permanent || (instance_exists(target) && scr_instance_exists_in_list(5913, target.buffs)))
    scr_custom_loop_animation(3, 11, image_speed);

if (is_permanent)
{
    x = xstart;
    y = ystart;
    light.x = x;
    light.y = y;
}
