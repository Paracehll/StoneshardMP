event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Hit_Chance", 5 * other.stage);
    ds_map_add(other.data, "CRT", 3 * other.stage);
    ds_map_add(other.data, "CTA", 5 * other.stage);
    ds_map_add(other.data, "FMB", -4 * other.stage);
}
