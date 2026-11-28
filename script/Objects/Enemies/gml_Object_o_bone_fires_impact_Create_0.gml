event_inherited();
image_speed = random_range(0.9, 1.1);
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
