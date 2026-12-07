image_xscale = power(speed / start_speed, 2);
image_yscale = image_xscale;
speed /= 1.28;

if (speed == 0)
    instance_destroy();
