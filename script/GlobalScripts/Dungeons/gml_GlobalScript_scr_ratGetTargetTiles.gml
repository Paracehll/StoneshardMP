function scr_ratGetTargetTiles(arg0, arg1)
{
    arg0 = angle_normalize(arg0);
    arg0 = math_round(arg0 / 45) * 45;
    var _gridX = x div 26;
    var _gridY = y div 26;
    var _fovHalf = arg1 / 2;
    var _tilesArray = [];
    
    for (var _i = -1; _i <= 1; _i++)
    {
        for (var _j = -1; _j <= 1; _j++)
        {
            if (_i == 0 && _j == 0)
                continue;
            
            var _targetGridX = _gridX + _i;
            var _targetGridY = _gridY + _j;
            
            if (!scr_ratCollisionCheck(_targetGridX, _targetGridY))
                array_push(_tilesArray, [_targetGridX, _targetGridY, point_direction(_gridX, _gridY, _targetGridX, _targetGridY)]);
        }
    }
    
    var _tilesArrayLength = array_length(_tilesArray);
    var _tilesPriorityArray = [];
    var _tilesOtherArray = [];
    var _directionFovLeft = arg0 - _fovHalf;
    var _directionFovRight = arg0 + _fovHalf;
    
    for (var _i = 0; _i < _tilesArrayLength; _i++)
    {
        var _tileArray = _tilesArray[_i];
        var _tileDirection = _tileArray[2];
        
        if (angle_in_range(_tileDirection, _directionFovLeft, _directionFovRight))
            array_push(_tilesPriorityArray, _tileArray);
        else
            array_push(_tilesOtherArray, _tileArray);
    }
    
    _tilesPriorityArray = array_shuffle(_tilesPriorityArray);
    _tilesOtherArray = array_shuffle(_tilesOtherArray);
    return [_tilesPriorityArray, _tilesOtherArray];
}
