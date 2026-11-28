function scr_guiLayoutOffsetUpdate(arg0, arg1 = 0, arg2 = 0, arg3 = true)
{
    with (arg0)
    {
        if (guiLayoutOffsetLeft != arg1 || guiLayoutOffsetTop != arg2)
        {
            guiLayoutOffsetLeft = arg1;
            guiLayoutOffsetTop = arg2;
            
            if (arg3)
                scr_guiContainerRebuild(guiBaseParent);
        }
    }
}
