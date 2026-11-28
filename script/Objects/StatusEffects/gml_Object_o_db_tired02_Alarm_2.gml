event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Miscast_Chance", 15);
    ds_map_add(other.data, "FMB", 15);
    ds_map_add(other.data, "MP_Restoration", -20);
    ds_map_add(other.data, "Cooldown_Reduction", 20);
}
