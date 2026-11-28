function scr_npc_get_nearest_target()
{
    var _size = array_length(target_array);
    var _target = instance_nearest(x, y, o_NPC_target);
    
    if (!instance_exists(_target))
        return -4;
    
    var _max_distance = scr_tile_distance_xy(x, y, _target.start_x, _target.start_y);
    
    for (var i = 0; i < _size; i++)
    {
        var _target_in_array = target_array[i];
        
        if (instance_exists(_target_in_array))
        {
            var _distance = scr_tile_distance_xy(x, y, _target_in_array.start_x, _target_in_array.start_y);
            
            if (_distance < _max_distance)
            {
                _target = _target_in_array;
                _max_distance = _distance;
            }
        }
    }
    
    return _target;
}
