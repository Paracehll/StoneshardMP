event_inherited();

with (target)
{
    ds_map_add(other.data, "Weapon_Damage", -5);
    ds_map_add(other.data, "Cooldown_Reduction", 7.5);
}
