function scr_normalizeImageScale()
{
    if (image_xscale < 0)
    {
        image_xscale = abs(image_xscale);
        x -= sprite_width;
    }
    
    if (image_yscale < 0)
    {
        image_yscale = abs(image_yscale);
        y -= sprite_height;
    }
}
