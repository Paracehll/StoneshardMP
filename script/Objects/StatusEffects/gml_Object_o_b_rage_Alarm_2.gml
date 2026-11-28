event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Weapon_Damage", 10);
    ds_map_add(other.data, "CRT", 5);
    ds_map_add(other.data, "CRTD", 20);
}
