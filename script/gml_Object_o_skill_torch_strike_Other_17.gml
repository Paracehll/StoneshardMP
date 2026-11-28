event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Fire_Chance", owner.AGL * 1.5);
    ds_map_replace(data, "Fire_Damage", 8);
    ds_map_replace(data, "Blunt_Damage", 8);
    ds_map_replace(data, "Hit_Chance", owner.Hit_Chance);
}
