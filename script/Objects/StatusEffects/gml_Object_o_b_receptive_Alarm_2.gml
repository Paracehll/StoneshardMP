event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Miscast_Chance", -10);
    ds_map_add(other.data, "Received_XP", 10);
    ds_map_add(other.data, "Psionic_Resistance", -25);
}
