event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "VSN", -VSN);
    ds_map_add(other.data, "Hit_Chance", -66);
    ds_map_add(other.data, "FMB", 66);
    ds_map_add(other.data, "Miscast_Chance", 66);
}
