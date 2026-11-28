event_inherited();
new_buff = 5941;

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Weapon_Damage", -10);
    ds_map_add(other.data, "CRT", -10);
    ds_map_add(other.data, "FMB", 10);
    ds_map_add(other.data, "PRR", -10);
}
