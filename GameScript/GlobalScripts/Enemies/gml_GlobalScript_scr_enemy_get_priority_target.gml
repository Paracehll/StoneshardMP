function scr_enemy_get_priority_target(arg0)
{
    var _array_size = array_length(arg0);
    
    if (_array_size == 0)
    {
        return -4;
    }
    else if (_array_size == 1)
    {
        return arg0[0];
    }
    else
    {
        var _target_points = array_create(0);
        
        for (var i = 0; i < _array_size; i++)
        {
            var _points = 0;
            var _target = arg0[i];
            
            if (!instance_exists(_target))
                continue;
            
            if (_target.isFakeMob)
                continue;
            
            _target = _target.id;
            var _add_points = 0;
            var _distance = scr_tile_distance_math(id, _target);
            
            if (_distance <= VSN)
            {
                _add_points = 30 - _distance;
                _points += _add_points;
            }
            
            _add_points = 0;
            
            if (_distance <= range)
            {
                _add_points = 30;
                _points += _add_points;
                
                if (_target.HP < _target.max_hp)
                {
                    var _time_to_kill = (6 - (_target.HP / DMG)) * 10;
                    _time_to_kill = math_round(_time_to_kill);
                    _time_to_kill = max(0, _time_to_kill);
                    _points += _time_to_kill;
                }
            }
            
            if (_distance == 1)
                _points += 30;
            
            var _key = string(_target.id);
            var _damage = ds_map_find_value(Received_Damage_Priority, _key);
            
            if (!__is_undefined(_damage))
                _points += _damage;
            
            _target_points[i] = _points;
        }
        
        var _max_points = 0;
        var _target_index = 0;
        var _size = array_length(_target_points);
        
        for (var i = 0; i < _size; i++)
        {
            if (_target_points[i] > _max_points)
            {
                _max_points = _target_points[i];
                _target_index = i;
            }
            else if (_target_points[i] == _max_points)
            {
                var _max_point_target = _target_points[_target_index];
                var _target = arg0[i];
                
                if (instance_exists(_target) && _target == target)
                {
                    var _key = string(_target.id);
                    var _damage = ds_map_find_value(Received_Damage_Priority, _key);
                    
                    if (__is_undefined(_damage))
                        _damage = 30;
                    else
                        _damage += 30;
                    
                    ds_map_replace(Received_Damage_Priority, _key, _damage);
                    _max_points = _target_points[i];
                    _target_index = i;
                }
            }
        }
        
        return arg0[_target_index];
    }
}
