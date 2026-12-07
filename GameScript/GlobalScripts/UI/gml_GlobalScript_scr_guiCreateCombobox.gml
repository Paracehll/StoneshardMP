function scr_guiCreateCombobox(arg0, arg1, arg2 = 0, arg3 = 0, arg4 = 0, arg5 = "N/A")
{
    var _combobox = -4;
    
    if (object_is_ancestor(arg1, o_combobox))
    {
        _combobox = scr_guiCreateContainer(arg0, arg1, arg2, arg3, arg4);
        
        with (_combobox)
        {
            text = arg5;
            event_user(14);
            event_user(15);
        }
    }
    
    return _combobox;
}
