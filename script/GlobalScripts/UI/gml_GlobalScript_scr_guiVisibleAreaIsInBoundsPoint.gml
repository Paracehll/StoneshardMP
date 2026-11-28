function scr_guiVisibleAreaIsInBoundsPoint(arg0, arg1, arg2)
{
    var _inBounds = false;
    
    with (arg0)
    {
        if (guiVisibleAreaParent == -4)
            _inBounds = true;
        else
            _inBounds = scr_isInBoundsPoint(arg1, arg2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
    }
    
    return _inBounds;
}
