if (duration != 0)
{
    instance_destroy();
    
    with (o_db_ghost_mark)
    {
        if (owner == other.target)
            instance_destroy();
    }
}
