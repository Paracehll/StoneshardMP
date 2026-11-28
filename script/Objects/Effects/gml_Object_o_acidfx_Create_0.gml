if (place_meeting(x, y, o_barrier) || !scr_is_ground(x, y))
{
    instance_destroy();
    exit;
}

event_inherited();
KD = random_range(4, 6);
depth = -y + 20;
image_index = random(image_number);
image_speed = random_range(0.7, 1);
alpha = 0;
lunalpha = 0;
light_scale_x = 0.2;
light_scale_y = light_scale_x;
scr_light_off();
scr_set_lt();
