event_inherited();

with (o_bandit_dog_parent)
{
    if (scr_tile_distance(id, other.target) <= VSN)
    {
        if (morale_value <= 0)
            morale_value = 10;
    }
}
