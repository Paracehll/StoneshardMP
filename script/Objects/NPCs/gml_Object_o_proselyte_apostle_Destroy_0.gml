event_inherited();

if (is_full_destroy)
{
    with (o_db_summoned_entity)
    {
        if (owner == other.owner)
            instance_destroy();
    }
}
