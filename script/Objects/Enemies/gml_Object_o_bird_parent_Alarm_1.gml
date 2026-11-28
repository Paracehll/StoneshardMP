with (o_bird_parent)
{
    if (!is_flying && scr_tile_distance(id, other.id) <= minDistanceCellsOtherBirds)
    {
        direction = irandom_range(other.direction - 45, other.direction + 45);
        event_user(1);
    }
}
