event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Hit_Chance", 25);
    ds_map_add(other.data, "CRT", 10);
}
