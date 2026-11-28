event_inherited();
image_speed = 1;
scr_light_off();
alpha = 0;
angle = 0;

if (instance_exists(o_player))
    len = point_distance(x, y, o_player.x, o_player.y);

depth = -y + 5;
image_yscale = 1;
is_created = false;
xx = 0;
yy = 0;
chance = 0;
is_crit = false;
duration = 0;
is_execute = false;
