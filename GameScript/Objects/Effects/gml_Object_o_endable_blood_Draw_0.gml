image_alpha /= 1.1;

if (image_alpha < 0.01)
    instance_destroy();

draw_self();
