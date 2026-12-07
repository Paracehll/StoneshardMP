event_inherited();
image_speed = 1;
scr_light_off();
always_visible = false;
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
chance_add = 1;

repeat (3)
{
    with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
    {
        speed = 3 + random(4);
        direction = random_range(45, 145);
    }
}

if (choose(0, 1))
    instance_create_depth((x - 13) + irandom_range(-5, 5), (y - 13) + irandom_range(-5, 5), 0, o_burning_decails);
