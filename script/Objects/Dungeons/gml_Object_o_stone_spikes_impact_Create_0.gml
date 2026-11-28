event_inherited();
visible = false;
image_speed = 0;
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

with (instance_create_depth(x, y, 0, o_stonespikescracks))
{
    other.cracks = id;
    owner = other.id;
}
