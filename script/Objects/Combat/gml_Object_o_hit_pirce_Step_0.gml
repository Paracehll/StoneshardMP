speed /= 1.44;
image_angle = direction;
image_alpha = speed / 7;
image_yscale = max(image_alpha, 0.1);

if (speed < sizeLimit)
    instance_destroy();

visible = !instance_exists(o_knockback);
