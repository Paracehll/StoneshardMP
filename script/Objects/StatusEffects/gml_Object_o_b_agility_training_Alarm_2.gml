event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "FMB", -5);
    ds_map_add(other.data, "Miscast_Chance", -5);
    ds_map_add(other.data, "CTA", 5);
    ds_map_add(other.data, "Received_XP", 5);
}
