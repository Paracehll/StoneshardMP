if (alarm[0] <= 0)
    image_alpha /= 1.01;

if (image_alpha < 0.01)
    instance_destroy();
