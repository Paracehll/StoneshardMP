event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "max_hp", -0.1 * max_hp);
    ds_map_add(other.data, "Fortitude", -10);
    ds_map_add(other.data, "Damage_Received", 10);
}
