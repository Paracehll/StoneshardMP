function scr_journalGetTarget(arg0, arg1, arg2 = false, arg3 = 0, arg4 = -4)
{
    if (arg2)
    {
        var _targetName = questText(ds_list_find_value(arg1, arg0 + 0));
        var _targetProgress = ds_list_find_value(arg1, arg0 + 2);
        var _targetProgressMax = ds_list_find_value(arg1, arg0 + 1);
        var _targetDescription = ds_list_find_value(arg1, arg0 + 3);
        var _targetCoordsList = ds_list_find_value(arg1, arg0 + 4);
        var _targetCoordsArray = [];
        
        if (_targetProgressMax > 1)
            _targetName += (" - " + string(_targetProgress) + "/" + string(_targetProgressMax));
        
        if (!ds_list_empty(_targetCoordsList))
        {
            var _key = ds_list_find_value_ext(_targetCoordsList, 0, "N/A");
            var _offsetX = ds_list_find_value_ext(_targetCoordsList, 1, 0);
            var _offsetY = ds_list_find_value_ext(_targetCoordsList, 2, 0);
            
            if (_key == "Absolute_Coordinate")
            {
                _targetCoordsArray[0] = _offsetX;
                _targetCoordsArray[1] = _offsetY;
            }
            
            if (_key == "CaravanCamp")
            {
                _targetCoordsArray[0] = scr_caravanPositionGetX() + _offsetX;
                _targetCoordsArray[1] = scr_caravanPositionGetY() + _offsetY;
            }
            else
            {
                var _locationData = scr_glmap_getLocation(_key);
                
                if (!__is_undefined(_locationData))
                {
                    _targetCoordsArray[0] = _locationData.x + _offsetX;
                    _targetCoordsArray[1] = _locationData.y + _offsetY;
                }
            }
        }
        
        return [_targetName, _targetProgress, _targetProgressMax, _targetDescription, _targetCoordsArray];
    }
    else
    {
        var _targetName = scr_contract_find_text(ds_list_find_value(arg1, arg0 + 3), 4 + arg3);
        var _targetProgress = ds_list_find_value(arg1, arg0 + 1);
        var _targetProgressMax = ds_list_find_value(arg1, arg0 + 2);
        var _targetComplete = ds_list_find_value(arg1, arg0 + 4);
        var _targetCoordsString = ds_list_find_value(arg1, arg0 + 5);
        var _targetCoordsArray = [];
        _targetName = scr_replace_contract_text(_targetName, scr_contract_get_dungeon_info(arg4), "%dungeon_name%");
        
        if (_targetProgressMax > 1)
            _targetName += (" - " + string(_targetProgress) + "/" + string(_targetProgressMax));
        
        if (is_string(_targetCoordsString))
        {
            var _targetCoordsStringArray = string_split_custom(_targetCoordsString, "/");
            var _targetCoordsStringArrayLength = array_length(_targetCoordsStringArray);
            
            for (var _i = 0; _i < _targetCoordsStringArrayLength; _i += 2)
                array_push(_targetCoordsArray, string_to_real(_targetCoordsStringArray[_i]), string_to_real(_targetCoordsStringArray[_i + 1]));
        }
        
        return [_targetName, _targetProgress, _targetProgressMax, _targetComplete, _targetCoordsArray];
    }
}
