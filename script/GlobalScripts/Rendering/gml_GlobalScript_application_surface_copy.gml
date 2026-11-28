function application_surface_copy()
{
    draw_surface_part(application_surface, global.gameframe_offset_left * global.cameraScale, global.gameframe_offset_top * global.cameraScale, global.cameraWidth * global.cameraScale, global.cameraHeight * global.cameraScale, 0, 0);
}
