function scr_guiContainerSizeMaxUpdate(arg0, arg1 = 999999, arg2 = 999999, arg3 = true)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            if (guiWidthMax != arg1 || guiHeightMax != arg2)
            {
                guiWidthMax = arg1;
                guiHeightMax = arg2;
                
                if (arg3)
                    scr_guiContainerRebuild(guiBaseParent);
            }
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerSizeMaxUpdate - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
