function scr_hoverCalculateOffsetY(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var _offset = 0;
    
    switch (arg4)
    {
        case 0:
            _offset = max(0, (arg1 - arg3) + arg5);
            break;
        
        case 2:
            _offset = arg1 + arg2 + arg5;
            break;
        
        case 1:
            if (arg3 > global.cameraHeight)
                _offset = 0;
            else
                _offset = clamp(((arg1 + (arg2 / 2)) - (arg3 / 2)) + arg5, 0, global.cameraHeight - arg3);
            
            break;
    }
    
    return _offset;
}
