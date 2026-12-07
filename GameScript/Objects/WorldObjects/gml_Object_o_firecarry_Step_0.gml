depth = -y;
speed /= 1.22;
image_xscale /= 1.2;

if (speed < 0.5)
    image_alpha /= 1.05;

image_yscale = image_xscale;

if (image_alpha <= 0)
    instance_destroy();

if (scr_chance_value(1, 1))
    image_alpha = 1;
