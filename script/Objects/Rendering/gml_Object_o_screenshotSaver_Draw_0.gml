if (!surface_exists(screenshot))
{
    screenshot = surface_create(screenshotWidth, screenshotHeight);
    screenshotRedraw = true;
}

if (screenshotRedraw)
{
    surface_set_target(screenshot);
    draw_clear_alpha(c_black, 1);
    gpu_set_blendenable(false);
    gpu_set_colorwriteenable(true, true, true, false);
    draw_surface_ext(application_surface, appSurfaceX, appSurfaceY, appSurfaceScale, appSurfaceScale, 0, c_white, 1);
    gpu_set_colorwriteenable(true, true, true, true);
    gpu_set_blendenable(true);
    __surface_reset_target();
    screenshotRedraw = false;
}

if (saveDirPath != "N/A")
    instance_destroy();
