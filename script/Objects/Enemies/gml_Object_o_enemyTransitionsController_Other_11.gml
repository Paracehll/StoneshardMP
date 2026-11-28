if (skipTurn)
{
    skipTurn = false;
    exit;
}

var _locationTag = scr_locationGenerateTag();
var _roomTag = scr_locationRoomGenerateTag();
var _enemiesList = enemiesList;
var _enemiesListSize = ds_list_size(_enemiesList);
var _enemiesPointsArray = enemiesPointsArray;
var _enemiesPointsArrayLength = array_length(_enemiesPointsArray);
var _i = 0;

repeat (_enemiesListSize)
{
    var _enemyMap = ds_list_find_value(_enemiesList, _i);
    var _enemyLocationTag = ds_map_find_value_ext(_enemyMap, "locationTag", "N/A");
    var _enemyRoomTag = ds_map_find_value_ext(_enemyMap, "roomTag", "N/A");
    var _turns = ds_map_find_value(_enemyMap, "turns") - 1;
    var _turnsInitial = ds_map_find_value_ext(_enemyMap, "turnsInitial", _turns);
    
    if (_turns <= 0)
    {
        var _pointX = -1;
        var _pointY = -1;
        _enemiesPointsArray = array_shuffle(_enemiesPointsArray);
        
        for (var _p = 0; _p < _enemiesPointsArrayLength; _p++)
        {
            var _targetPointArray = _enemiesPointsArray[_p];
            var _targetPointX = _targetPointArray[0];
            var _targetPointY = _targetPointArray[1];
            
            if (!scr_pat_prototype(_targetPointX, _targetPointY, 0, 0) && !position_meeting(_targetPointX, _targetPointY, o_unit))
            {
                _pointX = _targetPointX;
                _pointY = _targetPointY;
                break;
            }
        }
        
        if (_pointX != -1 && _pointY != -1)
        {
            var _enemyDataMap = ds_map_find_value(_enemyMap, "dataMap");
            var _enemySelfDataMap = ds_map_find_value(_enemyDataMap, "dataMap");
            ds_map_set(_enemyDataMap, "x", _pointX);
            ds_map_set(_enemyDataMap, "y", _pointY);
            ds_map_set(_enemySelfDataMap, "draw_x", _pointX);
            ds_map_set(_enemySelfDataMap, "draw_y", _pointY);
            ds_map_set(_enemySelfDataMap, "start_x", _pointX);
            ds_map_set(_enemySelfDataMap, "start_y", _pointY);
            ds_map_set(_enemySelfDataMap, "grid_x", _pointX div 26);
            ds_map_set(_enemySelfDataMap, "grid_y", _pointY div 26);
            
            with (scr_locationRoomEntityMobsInstanceCreate(_enemyDataMap))
            {
                roomEntityIsLoaded = true;
                scr_locationRoomEntityMobsSaveDataSet(id, _enemyDataMap);
                skip_turn = false;
                scr_enemy_registration();
                
                repeat (_turnsInitial)
                {
                    scr_states_duration_dec(id, false);
                    scr_skills_duration_dec(id);
                }
                
                scr_actionsLog("mobTransit", [scr_actionsLogGetName(id)]);
                scr_unit_light_update();
            }
            
            _enemyMap = __dsDebuggerMapDestroy(_enemyMap);
            ds_list_delete(_enemiesList, _i);
        }
    }
    else
    {
        ds_map_set(_enemyMap, "turns", _turns);
        _i++;
    }
}
