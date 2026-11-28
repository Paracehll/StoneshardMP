function scr_globalmapPaperArrayGetCenter(arg0, arg1)
{
    if (!(0 || global.playerGridX == -4))
    {
        var _tilesArrayLength = array_length(arg0);
        var _regionBorders = scr_globalmapPaperArrayGetBorders(arg0);
        var _centerX = (_regionBorders[0] + _regionBorders[2]) / 2;
        var _centerY = (_regionBorders[1] + _regionBorders[3]) / 2;
        var _x = -1;
        var _y = -1;
        var _distance = 999999;
        
        for (var _i = 0; _i < _tilesArrayLength; _i += 2)
        {
            var _pointX = arg0[_i];
            var _pointY = arg0[_i + 1];
            var _pointDistance = point_distance(_pointX, _pointY, _centerX, _centerY);
            
            if (_distance > _pointDistance)
            {
                _x = _pointX;
                _y = _pointY;
                _distance = _pointDistance;
            }
        }
        
        return [_x, _y];
    }
}
