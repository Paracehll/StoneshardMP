event_inherited();

if (is_data_exist)
{
    with (target)
    {
        ds_map_add(other.data, "Weapon_Damage", -20);
        ds_map_add(other.data, "CTA", -20);
        ds_map_add(other.data, "EVS", -20);
        ds_map_add(other.data, "Hit_Chance", -20);
        ds_map_add(other.data, "CRT", -20);
        ds_map_add(other.data, "FMB", 20);
        ds_map_add(other.data, "Cooldown_Reduction", 40);
    }
}
