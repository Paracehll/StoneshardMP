function scr_guiCreateSimple(arg0, arg1, arg2 = 0, arg3 = 0, arg4 = 0)
{
    var _instance = -4;
    
    if (object_is_ancestor(arg1, o_guiSimple))
    {
        global.guiInitVarsArray[0] = arg0;
        global.guiInitVarsArray[1] = scr_guiFindBaseParent(arg0);
        global.guiInitVarsArray[2] = scr_guiFindVisibleAreaParent(arg0);
        global.guiInitVarsArray[3] = arg3;
        global.guiInitVarsArray[4] = arg4;
        
        with (instance_create_depth(-15000, -15000, arg2, arg1))
        {
            if (!guiDestroyed)
            {
                scr_guiContainerChildAdd(guiParent, id);
                _instance = id;
            }
        }
    }
    else
    {
        show_error_message("GUI ERROR", "Script guiCreateSimple - object " + object_get_name(arg1) + " isn't simple!");
    }
    
    return _instance;
}
