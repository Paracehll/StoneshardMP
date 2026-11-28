event_inherited();

with (target)
{
    ds_map_replace(other.data, "Weapon_Damage", 6 * other.stage);
    ds_map_replace(other.data, "CRT", 3 * other.stage);
}
