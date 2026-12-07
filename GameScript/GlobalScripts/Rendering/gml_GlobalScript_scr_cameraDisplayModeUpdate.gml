function scr_cameraDisplayModeUpdate(arg0)
{
    if (os_type == os_windows)
    {
        global.gameframe_restoreRect_hx = [global.window_x, global.window_y, global.window_width, global.window_height];
        
        switch (arg0)
        {
            case "windowed":
                global.gameframe_can_input = true;
                global.gameframe_alpha = 1;
                gameframe_set_fullscreen(0);
                break;
            
            case "borderless":
                global.gameframe_can_input = false;
                global.gameframe_alpha = 0;
                gameframe_set_fullscreen(0);
                break;
            
            case "fullscreenBorderless":
                global.gameframe_can_input = false;
                global.gameframe_alpha = 0;
                gameframe_set_fullscreen(2);
                break;
            
            case "fullscreenExclusive":
                global.gameframe_can_input = false;
                global.gameframe_alpha = 0;
                gameframe_set_fullscreen(1);
                break;
            
            default:
                show_error_message("DISPALY MODE ERROR", "Display mode not found: " + string(arg0));
                break;
        }
    }
    else
    {
        window_set_fullscreen(arg0 == "fullscreenExclusive");
    }
    
    __show_debug_message("[CAMERA - DISPLAY] MODE UPDATED: " + string(arg0));
}
