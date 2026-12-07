function scr_globalmapMarkPOI(arg0, arg1, arg2)
{
    var _tilesArray = [];
    
    if (!(0 || global.playerGridX == -4))
    {
        var _directionX = -arg2;
        
        while (_directionX <= arg2)
        {
            var _directionY = -arg2;
            
            while (_directionY <= arg2)
            {
                var _x = arg0 + _directionX;
                var _y = arg1 + _directionY;
                
                if (scr_globalmapFogGet(_x, _y) == 0)
                {
                    var _tileType = scr_globaltile_get("Type", _x, _y, "N/A");
                    
                    if ((_tileType == "PointOfInterest" || _tileType == "Dungeon" || _tileType == "RandomEncounter") && !scr_globalmapRumorExists(_x, _y))
                    {
                        scr_globalmapRumorSet(_x, _y, "PointOfInterest");
                        array_push(_tilesArray, _x, _y);
                    }
                }
                
                _directionY++;
            }
            
            _directionX++;
        }
    }
    
    return _tilesArray;
}
