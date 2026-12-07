function scr_guiContainerChildrenSpaceUpdate(arg0, arg1 = 0, arg2 = 0, arg3 = true)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            if (guiChildrenSpaceLeft != arg1 || guiChildrenSpaceTop != arg2)
            {
                guiChildrenSpaceLeft = arg1;
                guiChildrenSpaceTop = arg2;
                
                if (arg3)
                    scr_guiContainerRebuild(guiBaseParent);
            }
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerChildrenSpaceUpdate - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
