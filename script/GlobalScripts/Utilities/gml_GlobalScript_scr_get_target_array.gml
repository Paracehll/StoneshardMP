function scr_get_target_array()
{
    var _target_array = [];
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            if (i == 0 && j == 0)
                continue;
            
            var _target = scr_tile_get_instance(x + (26 * i), y + (26 * j), 0, 0);
            
            if (_target && _target != id && scr_can_be_broken(_target))
            {
                var _size = array_length(_target_array);
                var _can_add = true;
                
                for (var k = 0; k < _size; k++)
                {
                    if (_target == _target_array[k])
                        _can_add = false;
                }
                
                if (_can_add)
                    _target_array[_size] = _target;
            }
        }
    }
    
    return _target_array;
}
