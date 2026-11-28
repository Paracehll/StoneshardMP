function scr_cursorUpdate(arg0, arg1 = 0)
{
    if (arg0 != global.cursor || arg1 != global.cursorIndex)
    {
        if (global.nativeCursor)
        {
            if (arg0 == 2123)
                window_set_cursor_normal();
            else
                window_set_cursor_sprite_ext(arg0, arg1, global.cursorScale, global.cursorScale, 16777215, 1);
        }
        
        global.cursor = arg0;
        global.cursorIndex = arg1;
    }
}
