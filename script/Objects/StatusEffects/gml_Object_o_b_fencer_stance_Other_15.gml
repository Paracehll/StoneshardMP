event_inherited();

with (target)
{
    ds_map_replace(other.data, "PRR", 5 * other.stage);
    ds_map_replace(other.data, "CTA", 5 * other.stage);
    ds_map_replace(other.data, "EVS", 5 * other.stage);
    ds_map_replace(other.data, "Bleeding_Chance", 8 * other.stage);
}
