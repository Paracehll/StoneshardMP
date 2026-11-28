event_inherited();
duration--;

if (duration == 0)
{
    with (o_db_ghost_mark)
    {
        if (owner == other.target)
        {
            duration = irandom_range(2, 4);
            event_user(4);
        }
    }
    
    instance_destroy();
}
