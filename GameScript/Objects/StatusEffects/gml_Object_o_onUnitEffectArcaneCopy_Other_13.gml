event_inherited();
image_alpha = scr_approach(image_alpha, 0, 0.2);

if (image_alpha == 0)
    instance_destroy();
