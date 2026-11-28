image_alpha = 1 - max(0, threshold - 0.2);

if (threshold == 1)
    instance_destroy();
else
    threshold = scr_approach(threshold, 1, 0.02);
