event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Weapon_Damage", 5);
    ds_map_add(other.data, "Armor_Piercing", 5);
    ds_map_add(other.data, "Bodypart_Damage", 10);
    ds_map_add(other.data, "Received_XP", 5);
}
