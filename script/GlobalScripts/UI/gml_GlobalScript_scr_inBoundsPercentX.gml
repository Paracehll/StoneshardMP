function scr_inBoundsPercentX(arg0, arg1, arg2, arg3)
{
    var _percent = 0;
    var _areaWidth = arg3 - arg2;
    
    if (arg1 != 0 && _areaWidth != 0)
    {
        var _areaLeft = clamp(arg2 - arg0, 0, arg1);
        var _areaRight = clamp(arg3 - arg0, 0, arg1);
        _percent = (_areaRight - _areaLeft) / min(arg1, _areaWidth);
    }
    
    return _percent;
}
