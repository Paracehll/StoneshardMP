event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Morale_Change", 0.25);
    ds_map_add(other.data, "Pain_Change", -0.5);
    ds_map_add(other.data, "Pain_Resistance", 50);
    ds_map_add(other.data, "Healing_Received", 25);
    ds_map_add(other.data, "Pain_Limit", -25);
}
