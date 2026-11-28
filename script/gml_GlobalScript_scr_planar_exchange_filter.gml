function scr_planar_exchange_filter(arg0, arg1, arg2, arg3)
{
    if (scr_barrier_filter(arg0, arg1, arg2, arg3))
    {
        var _inst = scr_tile_get_instance(arg2, arg3, 0, 0);
        
        if (instance_exists(_inst))
        {
            with (_inst)
            {
                if (object_is_ancestor(object_index, o_unit))
                {
                    if (is_sleeping || animation_state == "sleep")
                        return false;
                }
                else
                {
                    return true;
                }
            }
        }
    }
    else
    {
        return false;
    }
    
    return true;
}
