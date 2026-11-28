depth = -y;
speed /= 1.1;
image_alpha /= 1.08;
image_xscale += 0.04;
image_yscale = image_xscale;

if (image_alpha < 0.01)
    instance_destroy();
