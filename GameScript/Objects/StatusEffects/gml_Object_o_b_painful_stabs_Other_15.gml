event_inherited();

with (target)
{
    ds_map_replace(other.data, "CRT", 4 * other.stage);
    ds_map_replace(other.data, "CRTD", 10 * other.stage);
    ds_map_replace(other.data, "Bleeding_Chance", 12 * other.stage);
    ds_map_replace(other.data, "Weapon_Damage", 5 * other.stage);
}
