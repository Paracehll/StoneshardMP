event_inherited();
scr_light_off();
scr_damage_init();
image_speed = 0.85;
alarm[0] = 1;
angle = 0;

if (instance_exists(o_player))
    len = point_distance(x, y, o_player.x, o_player.y);

depth = -y + 2;
image_yscale = 1;
luft = 2 + random(3);
is_created = false;
xx = 0;
yy = 0;
