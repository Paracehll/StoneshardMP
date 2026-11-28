function scr_tile_get_instance(arg0, arg1, arg2 = 0, arg3 = 0)
{
    if (!instance_exists(o_controller))
        return -4;
    
    var _id = ds_grid_get_ext(o_controller.posgrid, (arg0 div 26) + arg2, (arg1 div 26) + arg3);
    
    if (_id)
    {
        with (_id)
        {
            if (object_is_ancestor(object_index, o_enemy) && Unbreakable)
                return -4;
            
            if (object_is_ancestor(object_index, o_door_parent) && is_execute)
                return -4;
            
            if (object_is_ancestor(object_index, o_sight))
                return -4;
            
            return id;
        }
    }
    
    return -4;
}

function scr_tile_check_enemy(arg0, arg1)
{
    var _id = ds_grid_get_ext(o_controller.posgrid, arg0, arg1);
    
    if (_id && instance_exists(_id))
        return object_is_ancestor(_id.object_index, o_unit);
    
    return false;
}
