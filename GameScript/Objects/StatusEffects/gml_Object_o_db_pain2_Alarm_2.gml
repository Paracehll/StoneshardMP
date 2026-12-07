event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Healing_Received", -30);
    ds_map_add(other.data, "FMB", 15);
    ds_map_add(other.data, "Miscast_Chance", 15);
    ds_map_add(other.data, "Hit_Chance", -5);
    ds_map_add(other.data, "Sanity_Change", -0.05);
    ds_map_add(other.data, "Morale_Change", -0.1);
}
