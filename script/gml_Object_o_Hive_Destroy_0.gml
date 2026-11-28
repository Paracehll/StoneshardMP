event_inherited();

if (is_full_destroy)
{
    with (corpse)
    {
        depth = other.depth;
        x = other.stX;
        y = other.stY;
    }
}
