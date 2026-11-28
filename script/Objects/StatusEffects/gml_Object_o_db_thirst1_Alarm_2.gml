event_inherited();

with (o_player)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Magic_Power", -10);
    ds_map_add(other.data, "Abilities_Energy_Cost", 10);
    ds_map_add(other.data, "Fatigue_Gain", -10);
    ds_map_add(other.data, "Morale_Change", -0.01);
}
