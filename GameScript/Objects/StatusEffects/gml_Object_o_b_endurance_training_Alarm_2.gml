event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Cooldown_Reduction", -10);
    ds_map_add(other.data, "Fatigue_Gain", 10);
    ds_map_add(other.data, "MP_Restoration", 10);
    ds_map_add(other.data, "Received_XP", 5);
}
