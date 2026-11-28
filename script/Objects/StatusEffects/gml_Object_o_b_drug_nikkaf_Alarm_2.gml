event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "VSN_Bonus", 15);
    ds_map_add(other.data, "Received_XP", 25);
    ds_map_add(other.data, "FMB", -10);
    ds_map_add(other.data, "Fatigue_Gain", 50);
    ds_map_add(other.data, "Sanity_Change", 0.1);
    ds_map_add(other.data, "Hunger_Resistance", 75);
}
