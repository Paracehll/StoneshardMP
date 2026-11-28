function scr_normalizeTileObject()
{
    scr_normalizeImageScale();
    x = math_round(x);
    y = math_round(y);
    image_xscale = math_round(image_xscale);
    image_yscale = math_round(image_yscale);
}
