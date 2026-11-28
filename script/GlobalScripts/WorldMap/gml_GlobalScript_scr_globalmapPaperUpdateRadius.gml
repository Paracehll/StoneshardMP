function scr_globalmapPaperUpdateRadius(arg0, arg1, arg2, arg3 = true)
{
    if (!(0 || global.playerGridX == -4))
    {
        arg2 = max(0, arg2 - 1);
        var _tilesArray = [];
        var _directionX = -arg2;
        
        while (_directionX <= arg2)
        {
            var _directionY = -arg2;
            
            while (_directionY <= arg2)
            {
                array_push(_tilesArray, arg0 + _directionX, arg1 + _directionY);
                _directionY++;
            }
            
            _directionX++;
        }
        
        scr_globalmapPaperUpdateArray(_tilesArray, arg3);
    }
}
