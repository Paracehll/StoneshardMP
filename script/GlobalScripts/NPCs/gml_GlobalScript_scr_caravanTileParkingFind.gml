function scr_caravanMovementTileFindParking(arg0, arg1, arg2, arg3)
{
    var _priorityArrays = [[0, 0], [1, 0, 1, 1, 0, 1, -1, 1, -1, 0, -1, -1, 0, -1, 1, -1], [2, 0, 2, 1, 2, 2, 1, 2, 0, 2, -1, 2, -2, 2, -2, 1, -2, 0, -2, -1, -2, -2, -1, -2, 0, -2, 1, -2, 2, -2, 2, -1]];
    var _prioritysArrayLength = array_length(_priorityArrays);
    var _endGridX = 999999;
    var _endGridY = 999999;
    var _path = path_add();
    var _pathPoints = 0;
    var _pathPointsMax = 999999;
    
    for (var _i = 0; _i < _prioritysArrayLength; _i++)
    {
        var _priorityArray = _priorityArrays[_i];
        var _priorityArrayLength = array_length(_priorityArray);
        
        for (var _j = 0; _j < _priorityArrayLength; _j += 2)
        {
            var _targetGridX = arg0 + _priorityArray[_j];
            var _targetGridY = arg1 + _priorityArray[_j + 1];
            
            if (scr_caravanMovementTileHasParking(_targetGridX, _targetGridY))
            {
                astar_grid_path(global.astarCaravanGrid, _path, arg2, arg3, (_targetGridX * 3) + 1, (_targetGridY * 3) + 1, true);
                _pathPoints = path_get_number(_path);
                
                if (_pathPoints < _pathPointsMax)
                {
                    _endGridX = _targetGridX;
                    _endGridY = _targetGridY;
                    _pathPointsMax = _pathPoints;
                }
            }
        }
        
        if (_endGridX != 999999 && _endGridY != 999999)
            break;
    }
    
    path_delete(_path);
    return [_endGridX, _endGridY];
}
