function scr_unit_boulder_find(arg0 = id, arg1 = true)
{
    var _distance = -1;
    var _target = -4;
    
    with (o_runic_boulder)
    {
        if (_distance == -1)
        {
            _distance = scr_tile_distance(id, arg0);
            _target = id;
        }
        else
        {
            var _distance_check = scr_tile_distance(id, arg0);
            
            if (_distance_check < _distance)
            {
                _target = id;
                _distance = _distance_check;
            }
        }
    }
    
    if (arg1)
    {
        if (instance_exists(_target))
            skill_target = _target;
    }
    
    return _target;
}
