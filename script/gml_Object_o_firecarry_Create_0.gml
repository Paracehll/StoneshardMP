image_xscale = random(45) / 100;
image_yscale = image_xscale;
image_angle = random(359);

if (!scr_is_ground(x, y))
    instance_destroy();

scr_set_lt();
