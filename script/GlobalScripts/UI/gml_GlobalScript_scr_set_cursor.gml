function scr_set_cursor()
{
    exit;
    
    if (!collision_point(global.guiMouseX, global.guiMouseY, c_GUI, 0, 0))
    {
        if (argument_count > 1)
            scr_set_cursor_on_GUI(argument[0], argument[1]);
        else
            scr_set_cursor_on_GUI(argument[0]);
    }
}
