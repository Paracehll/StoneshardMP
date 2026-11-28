if (sprite_index == -1)
{
    instance_destroy();
    exit;
}

if (threshold == 1)
    instance_destroy();
else
    threshold = scr_approach(threshold, 1, 0.01);
