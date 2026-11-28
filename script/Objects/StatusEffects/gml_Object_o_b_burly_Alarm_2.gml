event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "max_hp", 0.2 * max_hp);
    ds_map_add(other.data, "Fortitude", 25);
    ds_map_add(other.data, "Health_Restoration", 1.5);
}
