event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "max_mp", 0.25 * max_mp);
    ds_map_add(other.data, "MP_Restoration", 25);
    ds_map_add(other.data, "Abilities_Energy_Cost", -15);
}
