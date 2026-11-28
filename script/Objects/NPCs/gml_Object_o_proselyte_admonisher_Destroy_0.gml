event_inherited();

if (is_full_destroy)
{
    with (o_db_sin)
    {
        if (owner == other.id)
            instance_destroy();
    }
}
