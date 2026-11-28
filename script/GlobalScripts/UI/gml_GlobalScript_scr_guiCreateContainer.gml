function scr_guiCreateContainer(arg0, arg1, arg2 = 0, arg3 = 0, arg4 = 0, arg5 = 0, arg6 = -4, arg7 = -4)
{
    var _instance = -4;
    
    if (object_is_ancestor(arg1, o_guiContainer))
    {
        global.guiInitVarsArray[0] = arg0;
        global.guiInitVarsArray[1] = scr_guiFindBaseParent(arg0);
        global.guiInitVarsArray[2] = scr_guiFindVisibleAreaParent(arg0);
        global.guiInitVarsArray[3] = arg3;
        global.guiInitVarsArray[4] = arg4;
        global.guiInitVarsArray[5] = arg5;
        global.guiInitVarsArray[6] = arg6;
        global.guiInitVarsArray[7] = arg7;
        
        with (instance_create_depth(-15000, -15000, arg2, arg1))
        {
            if (!guiDestroyed)
            {
                scr_guiContainerChildAdd(guiParent, id);
                
                with (guiScrollbarHorizontal)
                    container = other.id;
                
                with (guiScrollbarVertical)
                    container = other.id;
                
                _instance = id;
            }
        }
    }
    else
    {
        show_error_message("GUI ERROR", "Script guiCreateContainer - object " + object_get_name(arg1) + " isn't container!");
    }
    
    return _instance;
}
