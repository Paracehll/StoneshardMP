function scr_guiInteractiveEventPerform(arg0, arg1)
{
    with (arg0)
    {
        if (guiType == 1)
        {
            if (guiInteractiveEvent != -4)
            {
                guiInteractiveState = arg1;
                event_user(guiInteractiveEvent);
                guiInteractiveState = -4;
            }
        }
        else
        {
            show_error_message("GUI ERROR", "Script guiInteractiveEventPerform - instance " + object_get_name(object_index) + " isn't interactive!");
        }
    }
}
