function scr_globalmapHighlightCreate(arg0, arg1, arg2, arg3, arg4)
{
    var _highlight = -4;
    
    with (o_globalmap)
    {
        _highlight = scr_guiCreateSimple(highlightsContainer, 2735, depth - 5, arg0 * 52 * global.glmapScale, arg1 * 52 * global.glmapScale);
        
        with (_highlight)
        {
            gridX = arg0;
            gridY = arg1;
            image_index = arg2;
            image_xscale = global.glmapScale;
            image_yscale = global.glmapScale;
            
            if (arg3 != -1)
                hoverID = scr_hoverCreate(id, id, arg3, arg4);
        }
    }
    
    return _highlight;
}
