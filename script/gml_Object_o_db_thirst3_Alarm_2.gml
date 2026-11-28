event_inherited();

with (o_player)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Magic_Power", -35);
    ds_map_add(other.data, "Abilities_Energy_Cost", 35);
    ds_map_add(other.data, "Fatigue_Gain", -35);
    ds_map_add(other.data, "Morale_Change", -0.2);
}

scr_random_speech("thirsty");
