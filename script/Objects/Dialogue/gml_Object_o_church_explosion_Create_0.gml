event_inherited();
depth = -1000;
image_speed = 0.2;
alpha = 1;
blend = make_color_rgb(219, 100, 255);

with (instance_create_depth(x, y, 0, o_spotlight))
{
    blend = make_color_rgb(219, 100, 255);
    alpha = 1;
    other.light = id;
    image_xscale = 9;
    image_yscale = 9;
}
