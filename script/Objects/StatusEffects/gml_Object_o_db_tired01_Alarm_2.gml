event_inherited();

with (target)
{
    ds_map_add(other.data, "Miscast_Chance", 5);
    ds_map_add(other.data, "FMB", 5);
    ds_map_add(other.data, "MP_Restoration", -5);
    ds_map_add(other.data, "Cooldown_Reduction", 10);
}
