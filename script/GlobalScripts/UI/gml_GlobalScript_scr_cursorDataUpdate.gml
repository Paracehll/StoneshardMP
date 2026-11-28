function scr_cursorDataUpdate(arg0)
{
    window_set_cursor(cr_none);
    
    if (!global.nativeCursor && os_type == os_windows)
        window_set_cursor_normal();
    
    global.cursor = 2123;
    global.cursorIndex = 0;
    global.cursorScale = math_round(global.window_ratio * global.cameraScale);
}
