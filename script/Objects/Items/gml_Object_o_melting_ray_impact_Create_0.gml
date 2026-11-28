event_inherited();
scr_light_off();
scr_set_lt();
instance_create_depth((x - 13) + irandom_range(-10, 10), (y - 13) + irandom_range(-10, 10), 0, o_burning_decails);

repeat (2 + irandom(2))
{
    with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
    {
        speed = 2 + random(2);
        direction = random_range(45, 145);
    }
}

image_alpha = 0;
image_speed = 0;
angle = 0;
len = 0;
alarm[4] = 1 + irandom(5);
depth = -y + 5;
image_yscale = 1;
image_angle = random_range(-6, 6);
is_created = false;
xx = 0;
yy = 0;
enemy_count = 0;
