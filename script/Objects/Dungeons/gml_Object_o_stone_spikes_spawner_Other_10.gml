if (!is_execute)
{
    is_execute = true;
    
    if (!scr_tile_get_instance(x, y, 0, 0) && !scr_pat_prototype(x, y, 0, 0))
    {
        with (instance_create_depth(x, y + 7, 0, o_stone_spikes_instance))
        {
            owner = other.owner;
            duration = scr_skill_get_duration(duration, owner);
        }
    }
    
    with (boulder)
    {
        last_attacker = id;
        event_user(3);
    }
}

instance_destroy();
