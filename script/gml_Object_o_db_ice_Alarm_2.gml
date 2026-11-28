event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Hit_Chance", -15);
    ds_map_add(other.data, "FMB", 15);
    ds_map_add(other.data, "Miscast_Chance", 15);
    ds_map_add(other.data, "CTA", -15);
    ds_map_add(other.data, "Frost_Resistance", -25);
    ds_map_add(other.data, "Swimming_Cost", 20);
}
