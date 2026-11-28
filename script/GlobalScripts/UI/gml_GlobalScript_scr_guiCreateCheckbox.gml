function scr_guiCreateCheckbox(arg0, arg1, arg2 = 0, arg3 = 0, arg4 = 0)
{
    var _checkbox = -4;
    
    if (object_is_ancestor(arg1, o_checkbox))
    {
        _checkbox = scr_guiCreateInteractive(arg0, arg1, arg2, arg3, arg4);
        
        with (_checkbox)
            event_user(14);
    }
    
    return _checkbox;
}
