global.glmapPanelsVisible = !global.glmapPanelsVisible;
global.glmapLegendVisible = global.glmapPanelsVisible;

with (guiParent)
{
    with (legendRender)
    {
        guiVisibility = global.glmapLegendVisible;
        scr_guiVisibleUpdate(id, guiVisibility);
        
        if (guiVisibility)
            scr_guiLayoutOffsetUpdate(id, visibleOffsetX, visibleOffsetY);
        else
            scr_guiLayoutOffsetUpdate(id, hiddenOffsetX, hiddenOffsetY);
    }
    
    with (controlsRender)
    {
        guiVisibility = global.glmapPanelsVisible;
        scr_guiVisibleUpdate(id, guiVisibility);
        
        if (guiVisibility)
            scr_guiLayoutOffsetUpdate(id, visibleOffsetX, visibleOffsetY);
        else
            scr_guiLayoutOffsetUpdate(id, hiddenOffsetX, hiddenOffsetY);
    }
}
