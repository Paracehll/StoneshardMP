event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Caustic_Damage", 12);
    ds_map_replace(data, "Armor_Piercing", 33);
    ds_map_replace(data, "Hit_Chance", 75);
    ds_map_replace(data, "Debuff_Chance", 25);
}
