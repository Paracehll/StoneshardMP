if (instance_exists(owner))
    image_alpha = scr_approach(image_alpha, 1, 0.025);
else if (image_alpha == 0)
    instance_destroy();
else
    image_alpha = scr_approach(image_alpha, 0, 0.025);

with (o_shader_start)
    saturationVignette = -(other.saturationMax * other.image_alpha);
