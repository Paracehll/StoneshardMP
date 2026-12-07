if (!alarm[0])
{
    if (!maxAlpha && image_alpha == 0)
        instance_destroy();
    else
        image_alpha = scr_approach(image_alpha, maxAlpha, alphaShift);
}
