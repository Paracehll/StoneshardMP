event_inherited();

if (is_data_exist)
{
    with (target)
    {
        ds_map_replace(other.data, "CRT", 2 * other.stage);
        ds_map_replace(other.data, "Hit_Chance", 3 * other.stage);
        ds_map_replace(other.data, "FMB", -3 * other.stage);
        ds_map_replace(other.data, "Skills_Energy_Cost", -3 * other.stage);
        ds_map_replace(other.data, "Cooldown_Reduction", -3 * other.stage);
    }
}
