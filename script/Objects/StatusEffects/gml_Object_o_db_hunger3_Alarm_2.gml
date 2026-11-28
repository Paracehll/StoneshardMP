event_inherited();

with (o_player)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Health_Restoration", -20);
    ds_map_add(other.data, "MP_Restoration", -20);
    ds_map_add(other.data, "Fatigue_Gain", -35);
    ds_map_add(other.data, "Morale_Change", -0.2);
}

scr_random_speech("hunger");
