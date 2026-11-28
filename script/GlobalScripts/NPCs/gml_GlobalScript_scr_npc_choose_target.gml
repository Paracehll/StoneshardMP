function scr_npc_choose_target(arg0)
{
    var _size = array_length(arg0);
    var _free_target_array = [];
    
    for (var i = 0; i < _size; i++)
    {
        var _target = arg0[i];
        
        if (instance_exists(_target))
        {
            var _target_is_busy = false;
            var _id = id;
            
            with (o_NPC)
            {
                if (id != _id && !is_simple)
                {
                    if (scr_tile_distance(_target, move_target) == 0)
                    {
                        _target_is_busy = true;
                        break;
                    }
                }
            }
            
            if (!_target_is_busy)
                array_push(_free_target_array, _target);
        }
    }
    
    _size = array_length(_free_target_array);
    
    if (_size > 0)
        return _free_target_array[irandom(_size - 1)];
    
    return -4;
}

function scr_npc_set_target(arg0, arg1 = arg0, arg2 = arg1, arg3 = arg2)
{
    target_array = [arg0, arg1, arg2, arg3];
    move_target = target_array[time_period];
}
