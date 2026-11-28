surfaceExists = surface_exists(surface);

if (surfaceRecreate)
{
    if (surfaceExists && (surfaceWidth != surface_get_width(surface) || surfaceHeight != surface_get_height(surface)))
    {
        surface_free(surface);
        surface = -4;
        surfaceExists = false;
    }
    
    surfaceRedraw = true;
    surfaceRecreate = false;
}

if (!surfaceExists)
{
    if (surfaceWidth > 0 && surfaceHeight > 0)
    {
        surface = surface_create(surfaceWidth, surfaceHeight);
        surfaceRedraw = true;
        surfaceExists = true;
    }
}

if (surfaceRedraw && surfaceExists)
{
    surface_set_target(surface);
    draw_clear_alpha(c_black, 0);
    event_user(11);
    __surface_reset_target();
    surfaceRedraw = false;
}
