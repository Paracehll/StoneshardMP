image_speed = 0;
image_index = image_number - 1;
depth = (-y + 25) - depthShift;
scr_disable_lt();

if (is_delete)
    instance_destroy();
