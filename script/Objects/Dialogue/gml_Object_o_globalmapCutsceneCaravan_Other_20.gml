event_inherited();
var _nextGridX = nextGridX;
var _nextGridY = nextGridY;

if (_nextGridX != -1 && _nextGridY != -1)
{
    var _discoveredTilesArrayLength = array_length(discoveredTilesArray);
    
    for (var _i = 0; _i < _discoveredTilesArrayLength; _i += 2)
    {
        var _tileX = discoveredTilesArray[_i];
        var _tileY = discoveredTilesArray[_i + 1];
        var _tileType = scr_globaltile_get("Type", _tileX, _tileY);
        var _tileSubtype = scr_globaltile_get("Subtype", _tileX, _tileY);
        
        if (_nextGridX == _tileX && _nextGridY == _tileY)
        {
            _tileType = scr_globaltile_get("Type", _tileX, _tileY);
            _tileSubtype = scr_globaltile_get("Subtype", _tileX, _tileY);
            
            if ((_tileType == "PointOfInterest" && (_tileSubtype != "Location" || scr_glmap_isHiddenPOI(_tileX, _tileY))) || (_tileType == "Dungeon" && _tileSubtype == "Cave"))
            {
                var _tilePointMiddle = cartPath.getTileMiddlePoint(0);
                trackAstarGridX = _tilePointMiddle[0];
                trackAstarGridY = _tilePointMiddle[1];
                break;
            }
        }
    }
}
