event_inherited();
KD = random_range(4, 6);
depth = -y + 20;
image_index = random(image_number);
image_speed = random_range(0.7, 1);
blend = 4235519;
light_scale_x = 0.2;
light_scale_y = light_scale_x;
scr_light_off();
scr_set_lt();

if (!scr_is_ground(x, y))
    instance_destroy();
