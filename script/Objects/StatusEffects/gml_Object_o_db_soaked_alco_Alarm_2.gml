event_inherited();

with (target)
{
    ds_map_replace(other.data, "Fire_Resistance", -20);
    ds_map_replace(other.data, "Shock_Resistance", -10);
    ds_map_replace(other.data, "FMB", 5);
    ds_map_add(other.data, "Miscast_Chance", 5);
}
