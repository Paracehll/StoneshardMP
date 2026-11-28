event_inherited();

if (is_full_destroy)
{
    with (o_summoned_entity)
    {
        if (owner == other.id)
            HP = 0;
    }
}
