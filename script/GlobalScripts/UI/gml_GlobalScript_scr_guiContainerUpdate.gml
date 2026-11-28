function scr_guiContainerUpdate(arg0)
{
    with (arg0)
    {
        if (guiType == 0)
        {
            if (guiLayoutUpdate)
            {
                if (guiParent == -4)
                {
                    guiLayoutOffsetX = guiLayoutOffsetLeft;
                    guiLayoutOffsetY = guiLayoutOffsetTop;
                }
                
                scr_guiContainerLayoutUpdate(id);
            }
            
            if (guiPositionUpdate)
            {
                if (guiParent == -4)
                {
                    x = guiLayoutOffsetX + guiPositionOffsetLeft;
                    y = guiLayoutOffsetY + guiPositionOffsetTop;
                }
                
                scr_guiContainerPositionUpdate(id);
            }
        }
    }
}
