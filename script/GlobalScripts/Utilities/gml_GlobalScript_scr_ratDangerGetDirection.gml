function scr_ratDangerGetDirection(arg0)
{
    var _collisionList = global.instancesList;
    var _collisionListSize = collision_circle_list(x, y, arg0, o_unit, false, false, _collisionList, true);
    var _gridX = x div 26;
    var _gridY = y div 26;
    var _direction = irandom(360);
    
    if (_collisionListSize > 0)
    {
        var _directionX = 0;
        var _directionY = 0;
        
        for (var _i = 0; _i < _collisionListSize; _i++)
        {
            with (ds_list_find_value(_collisionList, _i))
            {
                var _targetDirectionX = _gridX - (x div 26);
                var _targetDirectionY = _gridY - (y div 26);
                var _targetDistance = point_distance(0, 0, _targetDirectionX, _targetDirectionY);
                
                if (_targetDistance > 0)
                {
                    _directionX += _targetDirectionX;
                    _directionY += _targetDirectionY;
                }
            }
        }
        
        var _directionDistance = point_distance(0, 0, _directionX, _directionY);
        
        if (_directionDistance > 0)
        {
            _directionX /= _directionDistance;
            _directionY /= _directionDistance;
            _direction = point_direction(0, 0, _directionX, _directionY);
        }
    }
    
    __dsDebuggerListClear(_collisionList);
    return _direction;
}
