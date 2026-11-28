function scr_guiControllerInteractiveObjectUpdate(arg0, arg1)
{
    with (global.guiController)
    {
        if (!__is_undefined(arg0))
            interactiveObjectFocus = arg0;
        
        if (!__is_undefined(arg1))
            interactiveObjectGlobal = arg1;
    }
}
