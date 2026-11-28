function scr_guiInteractiveEventUpdate(arg0, arg1 = -4)
{
    with (arg0)
    {
        if (guiType == 1)
        {
            if (guiInteractiveEvent != arg1)
            {
                if (arg1 == -4)
                {
                    scr_guiControllerInteractiveRemove(id);
                    guiInteractiveEvent = arg1;
                }
                else
                {
                    guiInteractiveEvent = arg1;
                    scr_guiControllerInteractiveAdd(id);
                }
            }
        }
        else
        {
            show_error_message("GUI ERROR", "Script guiInteractiveEventUpdate - instance " + object_get_name(object_index) + " isn't interactive!");
        }
    }
}
