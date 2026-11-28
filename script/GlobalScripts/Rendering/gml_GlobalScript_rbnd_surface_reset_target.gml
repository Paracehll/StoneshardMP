global.surfaceResetCamera = true;

function surface_set_reset_camera(arg0)
{
    global.surfaceResetCamera = arg0;
    surface_reset_camera();
}

function surface_reset_camera()
{
    if (global.surfaceResetCamera && surface_get_target() == application_surface)
        camera_apply(global.cameraCurrent);
}

function __surface_reset_target()
{
    surface_reset_target();
    surface_reset_camera();
}
