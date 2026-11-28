function scr_guiContainerChildrenOffsetUpdate(arg0, arg1 = 0, arg2 = 0, arg3 = true)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            if (guiChildrenOffsetLeft != arg1 || guiChildrenOffsetTop != arg2)
            {
                guiChildrenOffsetLeft = arg1;
                guiChildrenOffsetTop = arg2;
                
                if (arg3)
                    scr_guiContainerRebuild(guiBaseParent, false, true);
            }
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerChildrenOffsetUpdate - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
