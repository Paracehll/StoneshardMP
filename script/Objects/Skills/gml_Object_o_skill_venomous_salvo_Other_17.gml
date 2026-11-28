event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Debuff_Chance", 50);
    ds_map_replace(data, "Poison_Damage", 16);
    ds_map_replace(data, "Hit_Chance", owner.Hit_Chance + 15);
}
