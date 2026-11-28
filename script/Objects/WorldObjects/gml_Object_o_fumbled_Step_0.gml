image_xscale = lerp(image_xscale, 1, 0.6);
image_yscale = image_xscale;
image_alpha /= 1.2;

if (image_alpha <= 0.01)
    instance_destroy();
