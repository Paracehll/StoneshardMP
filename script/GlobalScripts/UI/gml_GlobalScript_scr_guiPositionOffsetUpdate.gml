function scr_guiPositionOffsetUpdate(arg0, arg1 = 0, arg2 = 0, arg3 = true)
{
    with (arg0)
    {
        if (guiPositionOffsetLeft != arg1 || guiPositionOffsetTop != arg2)
        {
            guiPositionOffsetLeft = arg1;
            guiPositionOffsetTop = arg2;
            
            if (arg3)
                scr_guiContainerRebuild(guiBaseParent, false, true);
        }
    }
}
