function scr_journalTaskGetCoords(arg0, arg1 = false)
{
    var _targetsList = __dsDebuggerListCreate();
    var _targetsListSize = 0;
    var _targetGridX = -1;
    var _targetGridY = -1;
    
    if (arg1)
        scr_journalGetTargets(_targetsList, ds_map_find_value(arg0, "Tasks"), true, arg0);
    else
        scr_journalGetTargets(_targetsList, ds_map_find_value(arg0, "Targets"), false, arg0);
    
    _targetsListSize = ds_list_size(_targetsList);
    
    for (var _i = 0; _i < _targetsListSize; _i++)
    {
        var _targetDataArray = ds_list_find_value(_targetsList, _i);
        var _targetProgress = _targetDataArray[1];
        var _targetProgressMax = _targetDataArray[2];
        var _targetCoordsArray = _targetDataArray[4];
        
        if (_targetProgress != -2 && _targetProgress != _targetProgressMax && array_length(_targetCoordsArray))
        {
            _targetGridX = _targetCoordsArray[0];
            _targetGridY = _targetCoordsArray[1];
            break;
        }
    }
    
    if (_targetGridX == -1 && _targetGridY == -1)
    {
        _targetGridX = global.playerGridX;
        _targetGridY = global.playerGridY;
    }
    
    _targetsList = __dsDebuggerListDestroy(_targetsList);
    return [_targetGridX, _targetGridY];
}
