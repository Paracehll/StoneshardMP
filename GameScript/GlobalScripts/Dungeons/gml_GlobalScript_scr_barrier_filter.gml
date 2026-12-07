function scr_barrier_filter(arg0, arg1, arg2, arg3)
{
    if (scr_projectile_have_barriers(arg0, arg1, arg2, arg3))
        return false;
    
    var _inst = scr_tile_get_instance(arg2, arg3, 0, 0);
    
    if (instance_exists(_inst))
    {
        if (object_is_ancestor(_inst.object_index, o_door_parent) && _inst.is_execute)
            return true;
        
        if (!scr_can_be_broken(_inst))
            return false;
    }
    
    return true;
}
