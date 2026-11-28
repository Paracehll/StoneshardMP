if (easingPercent != 100 && alarm[0] == -1)
{
    image_xscale = easeOutBack(easingPercent / 100);
    image_yscale = image_xscale;
    easingPercent = scr_approach(easingPercent, 100, easingSpeed);
}
