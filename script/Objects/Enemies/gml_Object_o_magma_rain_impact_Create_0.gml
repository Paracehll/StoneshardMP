event_inherited();
scr_light_off();
image_speed = 1;
alpha = 0;
angle = 0;

if (instance_exists(o_player))
    len = point_distance(x, y, o_player.x, o_player.y);

depth = -y + 5;
target_angle = random_range(-12, 12);
target_yscale = random_range(0.8, 1.2);
sprite_index = choose(s_meteorrain01, s_meteorrain02, s_meteorrain03);
is_created = false;
alarm[0] = 1 + irandom(20);
visible = false;
image_speed = 0;
