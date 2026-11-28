with (o_globalmap)
{
    if (global.glmapPanelsVisible)
    {
        global.glmapLegendVisible = !global.glmapLegendVisible;
        
        with (legendRender)
        {
            guiVisibility = global.glmapLegendVisible;
            scr_guiVisibleUpdate(id, guiVisibility);
            
            if (guiVisibility)
                scr_guiLayoutOffsetUpdate(id, visibleOffsetX, visibleOffsetY);
            else
                scr_guiLayoutOffsetUpdate(id, hiddenOffsetX, hiddenOffsetY);
        }
    }
}
