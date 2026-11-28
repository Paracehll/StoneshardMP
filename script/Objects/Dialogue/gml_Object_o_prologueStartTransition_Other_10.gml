if (!surface_exists(surface))
{
    surface = surface_create(global.cameraWidth, global.cameraHeight);
    surface_set_target(surface);
    draw_clear_alpha(c_white, 1);
    __surface_reset_target();
}
