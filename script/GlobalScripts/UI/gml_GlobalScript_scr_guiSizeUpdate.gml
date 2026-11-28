function scr_guiSizeUpdate(arg0, arg1, arg2, arg3 = true)
{
    with (arg0)
    {
        if (guiWidth != arg1 || guiHeight != arg2)
        {
            guiWidth = arg1;
            guiHeight = arg2;
            
            if (arg3)
                scr_guiContainerRebuild(guiBaseParent);
        }
    }
}
