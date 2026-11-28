event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Healing_Received", -15);
    ds_map_add(other.data, "FMB", 5);
    ds_map_add(other.data, "Miscast_Chance", 5);
    ds_map_add(other.data, "Sanity_Change", -0.025);
    ds_map_add(other.data, "Morale_Change", -0.05);
}
