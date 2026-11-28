var _tilesArray = scr_ratGetTargetTiles(dir, dirFov);
var _tilesArrayLength = array_length(_tilesArray);
var _tileArray = -1;

if (_tilesArrayLength > 0)
{
    var _tilesPriorityArray = _tilesArray[0];
    var _tilesPriorityArrayLength = array_length(_tilesPriorityArray);
    var _tilesOtherArray = _tilesArray[1];
    var _tilesOtherArrayLength = array_length(_tilesOtherArray);
    _tileArray = -1;
    
    if (scr_chance_value(pointPriorityChance) && _tilesPriorityArrayLength > 0)
    {
        var _randomValue = (_tilesPriorityArrayLength == 1) ? 0 : irandom_range(0, _tilesPriorityArrayLength - 1);
        _tileArray = _tilesPriorityArray[_randomValue];
    }
    
    if (_tileArray == -1 && _tilesOtherArrayLength > 0)
    {
        var _randomValue = (_tilesOtherArrayLength == 1) ? 0 : irandom_range(0, _tilesOtherArrayLength - 1);
        _tileArray = _tilesOtherArray[_randomValue];
    }
}

tilesArrayPrevious = tilesArray;
tilesArray = _tilesArray;

if (_tileArray == -1)
{
    distance = 0;
}
else
{
    var _tileGridX = _tileArray[0];
    var _tileGridY = _tileArray[1];
    var _tileDirection = _tileArray[2];
    startX = x;
    startY = y;
    endX = (_tileGridX * 26) + 13 + irandom_range(-13, 13);
    endY = (_tileGridY * 26) + 13 + irandom_range(-13, 13);
    dir = _tileDirection;
    array_push(pointsArray, startX, startY, endX, endY);
    distance = point_distance(startX, startY, endX, endY);
    spd = math_round(100 / distance) * spdMultiplier;
}
