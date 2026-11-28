function scr_cursorInteract(arg0, arg1 = 6, arg2 = 4)
{
    if (!instance_exists(arg0))
        exit;
    
    with (o_controller)
    {
        var _current_pointed_instance = cursor_pointed_instance;
        cursor_pointed_instance = arg0;
        
        with (arg0)
            event_perform(arg1, arg2);
        
        if (cursor_pointed_instance == arg0)
            cursor_pointed_instance = _current_pointed_instance;
    }
}
