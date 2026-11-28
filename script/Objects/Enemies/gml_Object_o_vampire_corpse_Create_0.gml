mask_index = s_sqwer;
event_inherited();
visible = true;
blooddiss = 1;
depth = -y + 45;
image_speed = 0.3;
xx = xstart + random_range(-9, 9);
yy = ystart + random_range(-9, 9);

with (instance_create_depth(x, y, 0, o_spotlight))
{
    blend = 4235519;
    alpha = 0.83;
    lumalpha = alpha;
    y_shift = -10;
    other.light = id;
}

white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
diss = 300;
