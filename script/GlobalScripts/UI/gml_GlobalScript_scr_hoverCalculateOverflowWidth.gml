function scr_hoverCalculateOverflowWidth(arg0, arg1, arg2, arg3, arg4)
{
    var _overflowWidth = 0;
    
    switch (arg3)
    {
        case 0:
            _overflowWidth = max(0, (arg1 + arg2) - arg0 - arg4);
            break;
        
        case 2:
            _overflowWidth = max(0, (arg1 + arg2) - global.cameraWidth);
            break;
        
        case 1:
            _overflowWidth = max(0, (arg1 + arg2) - global.cameraWidth);
            break;
    }
    
    return _overflowWidth;
}
