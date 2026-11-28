function scr_guiContainerSpaceUpdate(arg0, arg1 = 0, arg2 = 0, arg3 = 0, arg4 = 0, arg5 = true)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            if (guiSpaceLeft != arg1 || guiSpaceTop != arg2 || guiSpaceRight != arg3 || guiSpaceBottom != arg4)
            {
                guiSpaceLeft = arg1;
                guiSpaceTop = arg2;
                guiSpaceRight = arg3;
                guiSpaceBottom = arg4;
                
                if (arg5)
                    scr_guiContainerRebuild(guiBaseParent);
            }
        }
        else
        {
            show_error_message("GUI ERROR", "guiContainerChildrenSpaceUpdate - instance " + object_get_name(object_index) + " isn't container!");
        }
    }
}
