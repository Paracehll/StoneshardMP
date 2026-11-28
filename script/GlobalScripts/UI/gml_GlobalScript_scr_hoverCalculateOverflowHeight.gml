function scr_hoverCalculateOverflowHeight(arg0, arg1, arg2, arg3, arg4)
{
    var _overflowHeight = 0;
    
    switch (arg3)
    {
        case 0:
            _overflowHeight = max(0, (arg1 + arg2) - arg0 - arg4);
            break;
        
        case 2:
            _overflowHeight = max(0, (arg1 + arg2) - global.cameraHeight);
            break;
        
        case 1:
            _overflowHeight = max(0, (arg1 + arg2) - global.cameraHeight);
            break;
    }
    
    return _overflowHeight;
}
