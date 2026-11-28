image_alpha = lerp(image_alpha, targetAlpha, 0.2);

if (abs(image_alpha - targetAlpha) < 0.01)
    instance_destroy();
