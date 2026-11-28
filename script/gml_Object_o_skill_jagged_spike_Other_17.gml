event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", owner.Hit_Chance - 20);
    ds_map_replace(data, "Poison_Damage", 6);
    ds_map_replace(data, "Piercing_Damage", 14);
}
