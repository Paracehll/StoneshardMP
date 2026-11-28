event_inherited();

with (owner)
{
    if (HP < (max_hp * 0.5))
        instance_destroy(other.id);
}
