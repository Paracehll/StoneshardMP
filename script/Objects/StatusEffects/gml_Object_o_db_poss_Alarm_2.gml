event_inherited();

with (target)
{
    if (is_player(target))
        ds_map_add(other.data, "Pain_Change", 1);
}
