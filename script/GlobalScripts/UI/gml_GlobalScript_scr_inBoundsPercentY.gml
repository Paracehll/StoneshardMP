function scr_inBoundsPercentY(arg0, arg1, arg2, arg3)
{
    var _percent = 0;
    var _areaHeight = arg3 - arg2;
    
    if (arg1 != 0 && _areaHeight != 0)
    {
        var _areaTop = clamp(arg2 - arg0, 0, arg1);
        var _areaBottom = clamp(arg3 - arg0, 0, arg1);
        _percent = (_areaBottom - _areaTop) / min(arg1, _areaHeight);
    }
    
    return _percent;
}
