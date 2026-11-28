event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Hit_Chance", 15);
    ds_map_add(other.data, "CTA", 15);
    ds_map_add(other.data, "EVS", 15);
    ds_map_add(other.data, "CRT", 10);
}
