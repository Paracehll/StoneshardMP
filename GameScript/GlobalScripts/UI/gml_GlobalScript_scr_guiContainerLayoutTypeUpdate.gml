function scr_guiContainerLayoutTypeUpdate(arg0, arg1, arg2 = true)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            if (guiLayoutType != arg1)
            {
                guiLayoutType = arg1;
                
                if (arg2)
                    scr_guiContainerRebuild(guiBaseParent);
            }
        }
        else
        {
            show_error_message("GUI ERROR", "scr_guiContainerLayoutTypeUpdate - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
