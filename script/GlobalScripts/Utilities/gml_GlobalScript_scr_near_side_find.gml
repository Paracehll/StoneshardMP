function scr_near_side_find(arg0, arg1)
{
    var _side = UnknownEnum.Value_0;
    var _dist = abs(arg1);
    var _check_dist = abs(arg0 - room_width);
    
    if (_check_dist < _dist)
    {
        _dist = _check_dist;
        _side = UnknownEnum.Value_1;
    }
    
    _check_dist = abs(arg1 - room_height);
    
    if (_check_dist < _dist)
    {
        _dist = _check_dist;
        _side = UnknownEnum.Value_2;
    }
    
    _check_dist = abs(arg0);
    
    if (_check_dist < _dist)
    {
        _dist = _check_dist;
        _side = UnknownEnum.Value_3;
    }
    
    switch (_side)
    {
        case UnknownEnum.Value_0:
            arg1 = 0;
            break;
        
        case UnknownEnum.Value_1:
            arg0 = room_width;
            break;
        
        case UnknownEnum.Value_2:
            arg1 = room_height;
            break;
        
        case UnknownEnum.Value_3:
            arg0 = 0;
            break;
    }
    
    return [arg0, arg1, _dist, _side];
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
