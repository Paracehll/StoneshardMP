function scr_animation_blocker_create(arg0 = id)
{
    with (instance_create_depth(x, y, 0, o_animation_blocker))
    {
        owner = arg0;
        
        with (arg0)
            lock_movement = false;
        
        return id;
    }
    
    return -4;
}
