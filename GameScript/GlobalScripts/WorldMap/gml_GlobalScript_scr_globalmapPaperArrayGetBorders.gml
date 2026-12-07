function scr_globalmapPaperArrayGetBorders(arg0)
{
    if (!(0 || global.playerGridX == -4))
    {
        var _tilesArrayLength = array_length(arg0);
        var _borderLeft = arg0[0];
        var _borderTop = arg0[1];
        var _borderRight = _borderLeft;
        var _borderBottom = _borderTop;
        
        for (var _i = 2; _i < _tilesArrayLength; _i += 2)
        {
            var _x = arg0[_i];
            var _y = arg0[_i + 1];
            _borderLeft = min(_borderLeft, _x);
            _borderTop = min(_borderTop, _y);
            _borderRight = max(_borderRight, _x);
            _borderBottom = max(_borderBottom, _y);
        }
        
        return [max(_borderLeft - 1, 0), max(_borderTop - 1, 0), min(_borderRight + 1, global.worldWidth - 1), min(_borderBottom + 1, global.worldHeight - 1)];
    }
}
