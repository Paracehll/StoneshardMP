function ctr_CartPath() constructor
{
    static updateTime = function(arg0, arg1, arg2)
    {
        timeRoad = arg0;
        timeField = arg1;
        timeForest = arg2;
    };
    
    static updateModifiers = function(arg0, arg1)
    {
        modifierTime = arg0;
        modifierPrice = arg1;
    };
    
    static generateTilesPointsArray = function(arg0)
    {
        var _pointsArrayLength = array_length(arg0);
        var _gridCurrentX = -1;
        var _gridCurrentY = -1;
        var _tilesPointsArray = [];
        var _tilePointsArray = [];
        var _tilesCount = 0;
        var _pointsCount = 0;
        
        for (var _i = 0; _i < _pointsArrayLength; _i += 3)
        {
            var _pointX = arg0[_i];
            var _pointY = arg0[_i + 1];
            var _pointWeight = arg0[_i + 2];
            var _gridTargetX = floor(_pointX / 3);
            var _gridTargetY = floor(_pointY / 3);
            
            if (_gridTargetX != _gridCurrentX || _gridTargetY != _gridCurrentY)
            {
                if (array_length(_tilePointsArray) > 0)
                {
                    array_push(_tilesPointsArray, _tilePointsArray);
                    _tilesCount++;
                    _tilePointsArray = [];
                }
                
                _gridCurrentX = _gridTargetX;
                _gridCurrentY = _gridTargetY;
            }
            
            array_push(_tilePointsArray, _pointX, _pointY, _pointWeight);
            _pointsCount++;
        }
        
        if (array_length(_tilePointsArray) > 0)
        {
            array_push(_tilesPointsArray, _tilePointsArray);
            _tilesCount++;
        }
        
        if (array_equals(tilesPointsArray, _tilesPointsArray))
        {
            return true;
        }
        else
        {
            tilesPointsArray = _tilesPointsArray;
            tilesCount = _tilesCount;
            pointsCount = _pointsCount;
            return false;
        }
    };
    
    static generateFromGrid = function(arg0, arg1, arg2, arg3, arg4)
    {
        var _path = path_add();
        var _timer = get_timer();
        astar_grid_path(arg0, _path, arg1, arg2, arg3, arg4, true);
        __show_debug_message("generateFromGrid ASTAR TIME ELAPSED: " + string(get_timer() - _timer));
        var _pathPointsNumber = path_get_number(_path);
        var _pointsArray = [];
        
        if (_pathPointsNumber == 2)
        {
            if (floor(path_get_point_x(_path, 0)) == floor(path_get_point_x(_path, 1)) && floor(path_get_point_y(_path, 0)) == floor(path_get_point_y(_path, 1)))
            {
                path_delete_point(_path, 1);
                _pathPointsNumber--;
            }
        }
        
        for (var _i = 0; _i < _pathPointsNumber; _i++)
        {
            var _pointX = floor(path_get_point_x(_path, _i));
            var _pointY = floor(path_get_point_y(_path, _i));
            var _pointWeight = astar_get_weight(arg0, _pointX, _pointY);
            array_push(_pointsArray, _pointX, _pointY, _pointWeight);
        }
        
        path_delete(_path);
        return generateTilesPointsArray(_pointsArray);
    };
    
    static generateFromMap = function(arg0)
    {
        type = ds_map_find_value(arg0, "type");
        modifierTime = ds_map_find_value(arg0, "modifierTime");
        modifierPrice = ds_map_find_value(arg0, "modifierPrice");
        timeRoad = ds_map_find_value(arg0, "timeRoad");
        timeField = ds_map_find_value(arg0, "timeField");
        timeForest = ds_map_find_value(arg0, "timeForest");
        return generateTilesPointsArray(scr_list_copy_to_array(ds_map_find_value(arg0, "pointsList")));
    };
    
    static convertToMap = function()
    {
        var _map = __dsDebuggerMapCreate();
        var _pointsList = __dsDebuggerListCreate();
        ds_map_add_list(_map, "pointsList", _pointsList);
        
        for (var _i = 0; _i < pointsCount; _i++)
        {
            var _pointDataArray = getPointData(_i);
            ds_list_add(_pointsList, _pointDataArray[0], _pointDataArray[1], _pointDataArray[2]);
        }
        
        ds_map_add(_map, "type", type);
        ds_map_add(_map, "modifierTime", modifierTime);
        ds_map_add(_map, "modifierPrice", modifierPrice);
        ds_map_add(_map, "timeRoad", timeRoad);
        ds_map_add(_map, "timeField", timeField);
        ds_map_add(_map, "timeForest", timeForest);
        return _map;
    };
    
    static clear = function()
    {
        if (tilesCount > 0)
        {
            tilesPointsArray = [];
            tilesCount = 0;
            pointsCount = 0;
        }
    };
    
    static getTime = function()
    {
        var _time = 0;
        
        for (var _i = 0; _i < pointsCount; _i++)
            _time += getPointTime(_i);
        
        var _timePartsArray = scr_timeGetPartsArray(_time);
        var _months = _timePartsArray[0];
        var _days = _timePartsArray[1];
        var _hours = _timePartsArray[2];
        var _minutes = _timePartsArray[3];
        return (_months * 43200) + (_days * 1440) + ((_hours + math_round(_minutes / 60)) * 60);
    };
    
    static getTilesCount = function()
    {
        return tilesCount;
    };
    
    static getPointsCount = function()
    {
        return pointsCount;
    };
    
    static getTilePointIndex = function(arg0)
    {
        var _points = 0;
        var _tileIndex = -1;
        var _tilePointIndex = -1;
        arg0 *= 3;
        
        for (var _i = 0; _i < tilesCount; _i++)
        {
            var _tilePointsArray = tilesPointsArray[_i];
            var _tilePointsArrayLength = array_length(_tilePointsArray);
            
            if ((_points + _tilePointsArrayLength) > arg0)
            {
                _tileIndex = _i;
                _tilePointIndex = arg0 - _points;
                break;
            }
            else
            {
                _points += _tilePointsArrayLength;
            }
        }
        
        return (_tileIndex == -1 && _tilePointIndex == -1) ? -1 : [_tileIndex, _tilePointIndex];
    };
    
    static getTileData = function(arg0)
    {
        var _tilePointsArray = array_get_ext(tilesPointsArray, arg0, -1);
        var _tilePointsArrayLength = (_tilePointsArray == -1) ? 0 : array_length(_tilePointsArray);
        var _tilePointsCopyArray = [];
        
        if (_tilePointsArrayLength > 0)
        {
            for (var _i = 0; _i < _tilePointsArrayLength; _i += 3)
                array_push(_tilePointsCopyArray, _tilePointsArray[_i], _tilePointsArray[_i + 1], _tilePointsArray[_i + 2]);
            
            return [floor(_tilePointsArray[0] / 3), floor(_tilePointsArray[1] / 3), _tilePointsCopyArray];
        }
        else
        {
            return [-1, -1, _tilePointsCopyArray];
        }
    };
    
    static getTileX = function(arg0)
    {
        return array_get(getTileData(arg0), 0);
    };
    
    static getTileY = function(arg0)
    {
        return array_get(getTileData(arg0), 1);
    };
    
    static getTilePoints = function(arg0)
    {
        return array_get(getTileData(arg0), 2);
    };
    
    static getTileMiddlePoint = function(arg0)
    {
        var _tilePointsArray = getTilePoints(arg0);
        var _tilePointsCount = array_length(_tilePointsArray) / 3;
        
        if (_tilePointsCount > 0)
        {
            if (_tilePointsCount == 1)
                return [_tilePointsArray[0], _tilePointsArray[1]];
            else
                return [_tilePointsArray[3], _tilePointsArray[4]];
        }
        else
        {
            return [-1, -1];
        }
    };
    
    static deleteTile = function(arg0)
    {
        if (arg0 > -1 && arg0 < tilesCount)
        {
            pointsCount -= (array_length(tilesPointsArray[arg0]) / 3);
            array_delete(tilesPointsArray, arg0, 1);
            tilesCount--;
            return true;
        }
        
        return false;
    };
    
    static deletePoint = function(arg0)
    {
        var _tilePointIndexArray = getTilePointIndex(arg0);
        
        if (_tilePointIndexArray != -1)
        {
            var _tileIndex = _tilePointIndexArray[0];
            var _tilePointIndex = _tilePointIndexArray[1];
            var _tilePointsArray = tilesPointsArray[_tileIndex];
            array_delete(_tilePointsArray, arg0, 3);
            pointsCount--;
            
            if (array_length(_tilePointsArray) == 0)
                deleteTile(_tileIndex);
            
            return true;
        }
        
        return false;
    };
    
    static getPointData = function(arg0)
    {
        var _tilePointIndexArray = getTilePointIndex(arg0);
        
        if (_tilePointIndexArray != -1)
        {
            var _tileIndex = _tilePointIndexArray[0];
            var _tilePointIndex = _tilePointIndexArray[1];
            var _tilePointsArray = tilesPointsArray[_tileIndex];
            return [_tilePointsArray[_tilePointIndex], _tilePointsArray[_tilePointIndex + 1], _tilePointsArray[_tilePointIndex + 2]];
        }
        
        return [-1, -1, 1000000];
    };
    
    static getPointX = function(arg0)
    {
        return array_get(getPointData(arg0), 0);
    };
    
    static getPointY = function(arg0)
    {
        return array_get(getPointData(arg0), 1);
    };
    
    static getPointWeight = function(arg0)
    {
        return array_get(getPointData(arg0), 2);
    };
    
    static getPointTileX = function(arg0)
    {
        return floor(getPointX(arg0) / 3);
    };
    
    static getPointTileY = function(arg0)
    {
        return floor(getPointY(arg0) / 3);
    };
    
    static getPointTime = function(arg0)
    {
        var _time = 0;
        
        switch (getPointWeight(arg0))
        {
            case 1:
                _time = timeRoad;
                break;
            
            case 12:
                _time = timeField;
                break;
            
            case 24:
                _time = timeForest;
                break;
        }
        
        return math_round(_time * modifierTime);
    };
    
    static getPointSpeed = function(arg0)
    {
        var _speed = 0;
        
        switch (getPointWeight(arg0))
        {
            case 1:
                _speed = 6;
                break;
            
            case 12:
                _speed = 8;
                break;
            
            case 24:
                _speed = 12;
                break;
        }
        
        return math_round(_speed * modifierTime);
    };
    
    static getPrice = function()
    {
        return 0;
    };
    
    type = -1;
    tilesPointsArray = [];
    tilesCount = 0;
    pointsCount = 0;
    timeRoad = 2;
    timeField = 20;
    timeForest = 40;
    modifierTime = 1;
    modifierPrice = 1;
}
