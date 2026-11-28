event_inherited();

with (o_container_parent)
{
    if (parent == other.id)
        parent = other.loot_object;
}
