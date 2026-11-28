function scr_unit_highlight_has(arg0 = false)
{
    var _checkPassed = arg0 ? scr_hl_check_simple() : scr_hl_check();
    
    if (_checkPassed)
        return true;
    
    var _aoeZonePassed = false;
    
    with (instance_position(x, y, o_skill_aoe_zone))
        _aoeZonePassed = visible;
    
    if (!_aoeZonePassed && is_poly_cell)
    {
        var _placeListCount = array_length(placelist);
        
        for (var i = 0; i < _placeListCount; i += 2)
        {
            var _x = grid_x + placelist[i];
            var _y = grid_y + placelist[i + 1];
            _x = (_x * 26) + 13;
            _y = (_y * 26) + 13;
            var _aoeZone = instance_position(_x, _y, o_skill_aoe_zone);
            
            if (instance_exists(_aoeZone))
            {
                _aoeZonePassed = _aoeZone.visible;
                break;
            }
        }
    }
    
    if (_aoeZonePassed)
        return true;
    
    var _tileIndicatorPassed = position_meeting(x, y, o_skill_tile_indicator);
    
    if (_tileIndicatorPassed)
        return true;
    
    return false;
}
