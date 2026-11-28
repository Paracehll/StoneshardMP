if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", 80 + owner.PRC);
    ds_map_replace(data, "Caustic_Damage", 8);
    ds_map_replace(data, "Poison_Damage", 4);
}

event_inherited();
