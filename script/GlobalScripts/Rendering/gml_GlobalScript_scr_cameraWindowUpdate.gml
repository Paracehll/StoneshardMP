function scr_cameraWindowUpdate()
{
    if ((window_get_x() != global.window_x || window_get_y() != global.window_y) || (window_get_width() != global.window_width || window_get_height() != global.window_height))
    {
        window_set_rectangle(global.window_x, global.window_y, global.window_width, global.window_height);
        __show_debug_message("[CAMERA - WINDOW] POSITION AND SIZE UPDATED: " + string(global.window_x) + ", " + string(global.window_y) + " | " + string(global.window_width) + "x" + string(global.window_height));
    }
}
