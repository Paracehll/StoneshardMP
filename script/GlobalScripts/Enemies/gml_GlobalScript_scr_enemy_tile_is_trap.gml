function scr_enemy_tile_is_trap(arg0, arg1, arg2 = false, arg3 = true)
{
    var _mark = scr_tile_mark_get_instance(arg0, arg1, arg2);
    
    if (instance_exists(_mark))
    {
        var _is_visible = ds_list_find_index(trap_found_list, _mark);
        
        if (!_is_visible || _mark.is_disarm)
            return false;
        
        if (is_keep_distance)
        {
            return true;
        }
        else
        {
            if (arg3)
            {
                if (canDisarm)
                    return false;
            }
            
            return true;
        }
    }
    
    return false;
}
