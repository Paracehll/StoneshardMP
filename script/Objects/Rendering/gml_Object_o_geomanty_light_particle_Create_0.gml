event_inherited();
is_execute = false;

with (instance_create_depth(x, y, 0, o_spotlight))
{
    light_scale_x = 0.1;
    light_scale_y = 0.1;
    other.light = id;
    alpha = 0.2;
    lumalpha = 0.2;
    blend = 4235519;
}

image_alpha = 1;
image_xscale = 0.3;
image_yscale = image_xscale;
unitCollisionEnabled = false;
