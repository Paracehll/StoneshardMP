event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "CRT", 5);
    ds_map_add(other.data, "Miracle_Chance", 5);
    ds_map_add(other.data, "Hit_Chance", 5);
    ds_map_add(other.data, "Received_XP", 5);
}
