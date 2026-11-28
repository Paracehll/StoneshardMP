function scr_guiFindVisibleAreaParent(arg0)
{
    var _visibleAreaParent = -4;
    
    with (arg0)
    {
        if (guiType == 0)
            _visibleAreaParent = guiVisibleAreaUpdate ? id : guiVisibleAreaParent;
        else
            _visibleAreaParent = guiVisibleAreaParent;
    }
    
    return _visibleAreaParent;
}
