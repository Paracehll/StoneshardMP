function scr_alarm_vision_update()
{
    if (!instance_exists(o_player))
        return false;
    
    var _playerStealth = false;
    var _distance = scr_tile_distance(5376, id);
    
    if (_distance <= VSN)
    {
        var _lineList = scr_bresenhams_line_get_list(x, y, o_player.x, o_player.y);
        var _lineListSize = ds_list_size(_lineList);
        var _barrier = false;
        
        for (var _i = 0; _i < _lineListSize; _i += 2)
        {
            var _x = ds_list_find_value(_lineList, _i) * 26;
            var _y = ds_list_find_value(_lineList, _i + 1) * 26;
            
            if (__is_undefined(_x) || __is_undefined(_y))
                continue;
            
            if (ds_grid_get_ext(o_controller.wallgrid, _x div 26, _y div 26))
            {
                _barrier = true;
                break;
            }
        }
        
        _lineList = __dsDebuggerListDestroy(_lineList);
        
        if (!_barrier)
        {
            var _vision = 0;
            
            if (_playerStealth)
                _vision = ((_distance > (VSN / 2)) ? 5 : 15) * (1 + (STL / 100));
            else
                _vision = 75;
            
            alarmPercent = min(100, alarmPercent + _vision);
        }
    }
}
