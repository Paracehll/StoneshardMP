event_inherited();

with (target)
{
    ds_map_add(other.data, "Bleeding_Resistance", -7);
    ds_map_add(other.data, "max_hp", -0.05 * max_hp);
}
