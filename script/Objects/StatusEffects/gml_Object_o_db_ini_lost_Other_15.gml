event_inherited();

with (target)
{
    ds_map_replace(other.data, "Hit_Chance", -5);
    ds_map_replace(other.data, "FMB", 5);
    ds_map_replace(other.data, "Cooldown_Reduction", 10);
    ds_map_replace(other.data, "Skills_Energy_Cost", 10);
}
