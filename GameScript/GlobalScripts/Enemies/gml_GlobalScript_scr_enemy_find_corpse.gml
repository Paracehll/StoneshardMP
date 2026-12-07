function scr_enemy_find_corpse(arg0 = "", arg1 = "", arg2 = VSN, arg3 = -4, arg4 = false, arg5 = false, arg6 = true)
{
    var _target = -4;
    var _min_distance = 100;
    var _corpse_count = 0;
    
    with (o_corpse)
    {
        if (is_busy)
            continue;
        
        if (arg0 != "")
        {
            if (!variable_instance_get(id, arg0))
                continue;
        }
        
        if (arg1 != "")
        {
            if (typeID != arg1)
                continue;
        }
        
        if (arg3 != -4)
        {
            if (!object_is(enemy_object_index, arg3))
                continue;
        }
        
        var _distance = scr_tile_distance(id, other.id);
        
        if (_distance < _min_distance && (!scr_pat_prototype(x, y, 0, 0) || (arg4 && x == other.x && y == other.y)))
        {
            _min_distance = _distance;
            _target = id;
            
            if (arg5)
                _corpse_count++;
        }
    }
    
    if (arg6)
    {
        if (_min_distance <= arg2)
        {
            skill_target = _target;
            
            if (arg5)
                return _corpse_count;
            
            return _target;
        }
    }
    
    if (arg5)
        return _corpse_count;
    
    return -4;
}
