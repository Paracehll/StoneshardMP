function scr_skill_summon_get_tile(arg0 = false, arg1 = 1, arg2 = false, arg3 = false)
{
    var _result = false;
    var _target = target;
    var _owner = id;
    
    if (!arg3)
        _owner = owner;
    
    if (!instance_exists(_target))
        _target = _owner;
    
    if (!instance_exists(_owner))
        return false;
    
    point_x = _owner.x;
    point_y = _owner.y;
    var _tile = scr_tile_around_target(_target, arg1, 1, true, false, arg0, false, arg2);
    
    if (array_length(_tile) && instance_exists(_target))
    {
        _result = true;
        point_x = _target.x + _tile[0];
        point_y = _target.y + _tile[1];
    }
    else
    {
        _result = false;
    }
    
    if ((point_x div 26) == (_owner.x div 26) && (point_y div 26) == (_owner.y div 26))
        _result = false;
    
    if (_result)
    {
        point_x = scr_round_cell(point_x);
        point_y = scr_round_cell(point_y);
    }
    
    return _result;
}
