if (percent < 100)
{
    percent += 10;
    var _easing = easeOutBack(percent / 100);
    scr_guiPositionOffsetUpdate(id, guiPositionOffsetLeft, -10 * (1 - _easing));
    image_xscale = 1 + (0.5 * (1 - _easing));
    image_yscale = image_xscale;
}
