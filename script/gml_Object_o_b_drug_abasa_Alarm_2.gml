event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Weapon_Damage", 20);
    ds_map_add(other.data, "CRTD", 30);
    ds_map_add(other.data, "Armor_Piercing", 20);
    ds_map_add(other.data, "Pain_Resistance", 50);
}
