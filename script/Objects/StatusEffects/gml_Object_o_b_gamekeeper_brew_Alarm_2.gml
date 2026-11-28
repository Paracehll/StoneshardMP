event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Received_XP", 10);
    ds_map_add(other.data, "Fatigue_Change", -0.01);
    ds_map_add(other.data, "Hunger_Resistance", 25);
    ds_map_add(other.data, "Pain_Resistance", 25);
    ds_map_add(other.data, "Abilities_Energy_Cost", -10);
    ds_map_add(other.data, "VSN_Bonus", 5);
}
