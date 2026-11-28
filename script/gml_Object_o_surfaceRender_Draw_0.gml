event_user(2);
event_user(3);

if (surfaceExists && surfaceDraw)
{
    var _surfaceX = x + surfaceOffsetX;
    var _surfaceY = y + surfaceOffsetY;
    
    if (drawBottom)
        _surfaceY += max(0, drawAreaHeight - (surfaceHeight * drawScale));
    
    if (surfacePremultAlpha)
    {
        gpu_set_blendmode_normal(101);
        scr_drawSurfaceClipped(surface, _surfaceX, _surfaceY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, drawScale, drawScale, image_blend, image_alpha);
        gpu_set_blendmode_normal(0);
    }
    else
    {
        scr_drawSurfaceClipped(surface, _surfaceX, _surfaceY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, drawScale, drawScale, image_blend, image_alpha);
    }
}
