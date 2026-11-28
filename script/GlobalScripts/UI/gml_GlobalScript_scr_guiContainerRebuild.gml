function scr_guiContainerRebuild(arg0, arg1 = true, arg2 = true)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            if (!guiLayoutUpdate)
                guiLayoutUpdate = arg1;
            
            if (!guiPositionUpdate)
                guiPositionUpdate = arg2;
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerRebuild - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
