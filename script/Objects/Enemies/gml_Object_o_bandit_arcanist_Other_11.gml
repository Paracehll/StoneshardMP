event_inherited();

with (o_planar_exchange)
{
    if (owner.id == other.id)
        target_array = other.target_array;
}
