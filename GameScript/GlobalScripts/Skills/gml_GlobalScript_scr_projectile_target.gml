function scr_projectile_target(arg0, arg1, arg2, arg3 = false, arg4 = id)
{
    if (object_is_ancestor(arg2.object_index, o_sight))
    {
        if (instance_exists(o_floor_target))
            arg2 = instance_create_depth(o_floor_target.x, o_floor_target.y, 0, o_attacked_target);
    }
    
    var _instances = scr_projectile_scan_tiles(arg0, arg1, arg4);
    var _lenght = array_length(_instances);
    
    for (var i = 0; i < _lenght; i++)
    {
        if (!arg3)
        {
            if (_instances[i] == arg2)
                return _instances[i];
        }
        
        if (_instances[i] != arg2 || !arg3)
        {
            if (variable_instance_exists(_instances[i], "size"))
            {
                if (_instances[i].size == "small")
                {
                    if (scr_chance_value(15))
                        return _instances[i];
                }
                
                if (_instances[i].size == "medium")
                {
                    if (scr_chance_value(50))
                        return _instances[i];
                }
                
                if (_instances[i].size == "large")
                    return _instances[i];
                
                if (_instances[i].size == "giant")
                    return _instances[i];
            }
        }
    }
    
    if (arg3)
        return -4;
    
    return arg2;
}
