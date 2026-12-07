event_inherited();

if (is_data_exist)
{
    with (target)
    {
        ds_map_replace(other.data, "Crit_Avoid", 4 * other.stage);
        ds_map_replace(other.data, "PRR", 3 * other.stage);
        ds_map_replace(other.data, "EVS", 3 * other.stage);
        ds_map_replace(other.data, "CTA", 3 * other.stage);
        ds_map_replace(other.data, "Bleeding_Resistance", 6 * other.stage);
    }
}
