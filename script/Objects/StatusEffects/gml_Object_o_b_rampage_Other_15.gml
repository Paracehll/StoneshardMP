event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Skills_Energy_Cost", -10 * other.stage);
    ds_map_add(other.data, "CRT", 4 * other.stage);
    ds_map_add(other.data, "Bleeding_Chance", 15 * other.stage);
    ds_map_add(other.data, "FMB", -3 * other.stage);
}
